<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Quiz de RPA</title>
         <link rel="stylesheet" type="text/css" href="../css/style.css"/>
        <style>
          body { font-family: Arial, sans-serif; margin: 20px; }
          h1 { color: #2a7ae2; }
          .pregunta { margin-bottom: 20px; }
          ul { list-style-type: none; padding-left: 0; }
          li { margin: 5px 0; }
          label { cursor: pointer; }
        </style>
      </head>
      <body>
        <h1>Quiz de RPA</h1>

        <!-- Agrupar por pregunta_id -->
        <xsl:for-each select="DATA/ROW[not(preceding-sibling::ROW/pregunta_id = pregunta_id)]">
          <div class="pregunta">
            <p>
              <b>Pregunta <xsl:value-of select="pregunta_id"/>:</b>
              <xsl:value-of select="enunciado"/>
            </p>
            <ul>
              <!-- Respuestas como radio buttons -->
              <xsl:for-each select="/DATA/ROW[pregunta_id=current()/pregunta_id]">
                <li>
                  <label>
                    <input type="radio">
                      <xsl:attribute name="name">
                        <xsl:text>pregunta_</xsl:text>
                        <xsl:value-of select="pregunta_id"/>
                      </xsl:attribute>
                      <xsl:attribute name="value">
                        <xsl:value-of select="respuesta"/>
                      </xsl:attribute>
                    </input>
                    <xsl:value-of select="respuesta"/>
                  </label>
                </li>
              </xsl:for-each>
            </ul>
          </div>
        </xsl:for-each>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>