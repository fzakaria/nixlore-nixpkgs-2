From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentimestamps-client: add maintainer
Date: Sun, 04 Dec 2022 09:55:43 +0000
Message-ID: <204429.patch.16b303d65b27@nixpkgs.nixlore.dev>
In-Reply-To: <204429@nixpkgs.nixlore.dev>
References: <204429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204429/commits/16b303d65b273d80094d8ce0ae7eb18bf613bb73
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentimestamps-client/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/opentimestamps-client/default.nix b/pkgs/tools/misc/opentimestamps-client/default.nix
index 939e5c8c72fa..6c17cf62a640 100644
--- a/pkgs/tools/misc/opentimestamps-client/default.nix
+++ b/pkgs/tools/misc/opentimestamps-client/default.nix
@@ -18,9 +18,10 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [ opentimestamps appdirs GitPython pysocks ];
 
-  meta = {
+  meta = with lib; {
     description = "Command-line tool to create and verify OpenTimestamps proofs";
     homepage = "https://github.com/opentimestamps/opentimestamps-client";
-    license = lib.licenses.lgpl3;
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ erikarvstedt ];
   };
 }
