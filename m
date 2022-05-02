From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.gensim: remove whitespace
Date: Mon, 02 May 2022 16:39:03 +0000
Message-ID: <171285.patch.12082b1f9446@nixpkgs.nixlore.dev>
In-Reply-To: <171285@nixpkgs.nixlore.dev>
References: <171285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171285/commits/12082b1f9446284b42160c823060831ab473e01a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gensim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 06d645e13c6e..3a6fc0d254a9 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     hash = "sha256-mV69KXCjHUfBAKqsECEvR+K/EuKwZTbTiIPJUf807vE=";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     cython
   ];
 
