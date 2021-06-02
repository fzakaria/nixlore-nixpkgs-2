From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] typedb: reformatted using `nixpkgs-fmt`
Date: Wed, 02 Jun 2021 09:35:37 +0000
Message-ID: <125350.patch.c25bc4431e12@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/c25bc4431e1251315dee512d05112572a3463ef4
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 80ac9261315f..1debb4e82d49 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -34,10 +34,10 @@ let
     ---
     > JAVA_BIN=${openjdk}/bin/java
     32c32
-    <     which "$'' + "{JAVA_BIN}\" > /dev/null\n"+
-    "---\n"+
-    ">     ${which}/bin/which \"$" + "{JAVA_BIN}\" > /dev/null";
-  
+    <     which "$'' + "{JAVA_BIN}\" > /dev/null\n" +
+  "---\n" +
+  ">     ${which}/bin/which \"$" + "{JAVA_BIN}\" > /dev/null";
+
   typedb-properties-patch = ''
     19c19
     < server.data=server/data/
