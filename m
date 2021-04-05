From: "cytopia" <cytopia@everythingcli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwncat: 0.1.0 -> 0.1.1
Date: Mon, 05 Apr 2021 15:30:25 +0000
Message-ID: <118606.patch.a218db1f6693@nixpkgs.nixlore.dev>
In-Reply-To: <118606@nixpkgs.nixlore.dev>
References: <118606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118606/commits/a218db1f6693e515818c4f5784743161ce33381e
X-GitHub-Login: cytopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove leading space in description
---
 pkgs/tools/security/pwncat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/pwncat/default.nix b/pkgs/tools/security/pwncat/default.nix
index 559dc8d8e3c4..67cfac9085fa 100644
--- a/pkgs/tools/security/pwncat/default.nix
+++ b/pkgs/tools/security/pwncat/default.nix
@@ -5,18 +5,18 @@
 
 buildPythonApplication rec {
   pname = "pwncat";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0sfdqphs0v3lj3vffda4w05r6sqir7qafa8lmlh0wr921wyiqwag";
+    sha256 = "62e625e9061f037cfca7b7455a4f7db4213c1d1302e73d4c475c63f924f1805f";
   };
 
   # Tests requires to start containers
   doCheck = false;
 
   meta = with lib; {
-    description = " TCP/UDP communication suite";
+    description = "TCP/UDP communication suite";
     homepage = "https://pwncat.org/";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
