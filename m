From: "Filipe Regadas" <oss@regadas.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trino-cli: 410 -> 412
Date: Sat, 08 Apr 2023 07:41:14 +0000
Message-ID: <225271.patch.5b6baa6c8c76@nixpkgs.nixlore.dev>
In-Reply-To: <225271@nixpkgs.nixlore.dev>
References: <225271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225271/commits/5b6baa6c8c763735a630854e3a0a360712ab6216
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/trino-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/trino-cli/default.nix b/pkgs/development/tools/database/trino-cli/default.nix
index 8d9e8ac4c7fd..805dc2c7cded 100644
--- a/pkgs/development/tools/database/trino-cli/default.nix
+++ b/pkgs/development/tools/database/trino-cli/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "trino-cli";
-  version = "410";
+  version = "412";
 
   jarfilename = "${pname}-${version}-executable.jar";
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://maven/io/trino/${pname}/${version}/${jarfilename}";
-    sha256 = "sha256-8ywle5z8OOFejAsBKSrh8RvaKyO1zht1My4QjKe/Lps=";
+    sha256 = "sha256-jVz4VjlCVzuKOSa99vhmiu8v0ISIoCU9Vv9tRQ5vcX4=";
   };
 
   dontUnpack = true;
