From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] debug QtCreatorAPI.cmake patch
Date: Fri, 02 Sep 2022 20:01:36 +0000
Message-ID: <189504.patch.acd7f6f25cb4@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/acd7f6f25cb42796c61a3e1521a3206b25406b14
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/QtCreatorAPI.cmake | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/qtcreator/QtCreatorAPI.cmake b/pkgs/development/tools/qtcreator/QtCreatorAPI.cmake
index 68461f8bcd68..ec63e3a3f13b 100644
--- a/pkgs/development/tools/qtcreator/QtCreatorAPI.cmake
+++ b/pkgs/development/tools/qtcreator/QtCreatorAPI.cmake
@@ -30,7 +30,7 @@ file(RELATIVE_PATH RELATIVE_DOC_PATH "/${IDE_BIN_PATH}" "/${IDE_DOC_PATH}")
 list(APPEND DEFAULT_DEFINES
   RELATIVE_PLUGIN_PATH="${RELATIVE_PLUGIN_PATH}"
   RELATIVE_LIBEXEC_PATH="${RELATIVE_LIBEXEC_PATH}"
-  RELATIVE_DATA_PATH="${RELATIVE_DATA_PATH}"
+  RELATIVE_DATA_PATH="/RELATIVE_DATA_PATH/from/QtCreatorAPI.cmake"
   RELATIVE_DOC_PATH="${RELATIVE_DOC_PATH}"
 )
 
