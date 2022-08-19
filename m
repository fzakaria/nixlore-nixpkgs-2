From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sphinx-book-theme/default.nix
Date: Fri, 19 Aug 2022 07:34:24 +0000
Message-ID: <187401.patch.34b445ad3099@nixpkgs.nixlore.dev>
In-Reply-To: <187401@nixpkgs.nixlore.dev>
References: <187401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187401/commits/34b445ad309954587f19fd61ddf9015e493f9739
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-book-theme/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
index 7fedd5d8182c..10f45cb6a7d5 100644
--- a/pkgs/development/python-modules/sphinx-book-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-book-theme/default.nix
@@ -23,9 +23,6 @@ buildPythonPackage rec {
     sha256 = "9685959dbbb492af005165ef1b9229fdd5d5431580ac181578beae3b4d012d91";
   };
 
-  postPatch = ''
-  '';
-
   propagatedBuildInputs = [
     sphinx
     pydata-sphinx-theme
