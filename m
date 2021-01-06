From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/69] music utils
Date: Wed, 06 Jan 2021 00:45:37 +0000
Message-ID: <108536.patch.e83b75d4650a@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/e83b75d4650acea3fd8823be239ef981d6927930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-music-utils/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-music-utils/default.nix b/pkgs/development/python-modules/google-music-utils/default.nix
index cf241b15578d..801b4b78a178 100644
--- a/pkgs/development/python-modules/google-music-utils/default.nix
+++ b/pkgs/development/python-modules/google-music-utils/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , audio-metadata
 , multidict
-, wrapt
 , poetry
 , pytestCheckHook
 }:
@@ -28,7 +27,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry ];
 
-  propagatedBuildInputs = [ audio-metadata multidict /*wrapt*/ ];
+  propagatedBuildInputs = [ audio-metadata multidict ];
 
   checkInputs = [ pytestCheckHook ];
 
