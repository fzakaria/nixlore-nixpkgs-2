From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] onlyoffice-documentserver-bin: bump version to 6.4.2
Date: Tue, 21 Sep 2021 16:19:32 +0000
Message-ID: <138818.patch.884e8d8fe49c@nixpkgs.nixlore.dev>
In-Reply-To: <138818@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818/commits/884e8d8fe49cf497109045a66a35c75999023498
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/onlyoffice-documentserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index 5961031654a8..06f5ac897842 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "onlyoffice-documentserver";
-  version = "6.4.1";
+  version = "6.4.2";
   src = fetchurl {
     url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
-    sha256 = "0q9ara3l7l0k4hx0kk36kkvzka5kw7fqk3r45zdfsx6ac8gnvm70";
+    sha256 = "00c91s57qiw6kd15qi14y0jb2wbjlpdcwvfmrvck5faic21bfh2i";
   };
 
   nativeBuildInputs = [
