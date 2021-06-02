From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] typedb: removed unneccessary file
Date: Wed, 02 Jun 2021 09:35:36 +0000
Message-ID: <125350.patch.092a46173849@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/092a461738492fc636d0ac78285d95431b2718b5
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/typedbWrapper.sh_changed | 19 -------------------
 1 file changed, 19 deletions(-)
 delete mode 100644 pkgs/servers/typedb/typedbWrapper.sh_changed

diff --git a/pkgs/servers/typedb/typedbWrapper.sh_changed b/pkgs/servers/typedb/typedbWrapper.sh_changed
deleted file mode 100644
index 7d2b1bd43024..000000000000
--- a/pkgs/servers/typedb/typedbWrapper.sh_changed
+++ /dev/null
@@ -1,19 +0,0 @@
-echo " ====================== here =============== "
-if [ -z "$TYPEDB_SERVER_DATA" ]; then
-  TYPEDB_SERVER_DATA="initialdata"
-  mkdir $TYPEDB_SERVER_DATA
-fi;
-echo " ====================== here =============== "
-if [ -z "$TYPEDB_SERVER_LOGS" ]; then
-  TYPEDB_SERVER_LOGS="initialLogs"
-  mkdir $TYPEDB_SERVER_LOGS
-fi;
-echo " ====================== here =============== "
-if [ -z "$'' + ''TYPEDB_SERVER_PORT" ]; then
-  TYPEDB_SERVER_PORT="initialPort"
-fi;
-
-
-echo " ====================== here =============== "
-ls
-../typedb server --data=$TYPEDB_SERVER_DATA --logs=$TYPEDB_SERVER_LOGS --port=$TYPEDB_SERVER_PORT
