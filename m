From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytesseract: update attr ordering
Date: Fri, 20 May 2022 11:18:34 +0000
Message-ID: <173752.patch.3b9965c34abf@nixpkgs.nixlore.dev>
In-Reply-To: <173752@nixpkgs.nixlore.dev>
References: <173752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173752/commits/3b9965c34abf3e26d1e5a7a17cd5d9d0297c8ed0
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pytesseract/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytesseract/default.nix b/pkgs/development/python-modules/pytesseract/default.nix
index bd5e1a223eb8..c99e6acbfbfe 100644
--- a/pkgs/development/python-modules/pytesseract/default.nix
+++ b/pkgs/development/python-modules/pytesseract/default.nix
@@ -8,8 +8,8 @@ buildPythonPackage rec {
   format = "pyproject";
 
   src = fetchFromGitHub {
-    repo = pname;
     owner = "madmaze";
+    repo = pname;
     rev = "v${version}";
     sha256 = "sha256-CyKXtaIE/8iPLqi0GHVUgTeJDYZyWBjkRvOKJJKCxZo=";
   };
