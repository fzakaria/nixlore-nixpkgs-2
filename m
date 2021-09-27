From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] rPackages.ArrayExpressHTS: add missing buildInputs
Date: Mon, 27 Sep 2021 08:23:30 +0000
Message-ID: <139609.patch.3f72620275f1@nixpkgs.nixlore.dev>
In-Reply-To: <139609@nixpkgs.nixlore.dev>
References: <139609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139609/commits/3f72620275f1b58bf66fa6e99b10d365a8f136f7
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 77df85f98914..2f242c40fe23 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -466,6 +466,7 @@ let
     rsvg = [ pkgs.librsvg.dev ];
     ssh = with pkgs; [ libssh ];
     s2 = [ pkgs.openssl.dev ];
+    ArrayExpressHTS = with pkgs; [ zlib.dev curl.dev which ];
   };
 
   packagesRequireingX = [
