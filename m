From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.exif: 1.3.5 -> 1.6.0
Date: Thu, 18 May 2023 19:14:07 +0000
Message-ID: <232688.patch.8c3476dfdfac@nixpkgs.nixlore.dev>
In-Reply-To: <232688@nixpkgs.nixlore.dev>
References: <232688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232688/commits/8c3476dfdfac6ba97221413c7fd95f18377b00f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/TNThieding/exif/-/compare/v1.3.5...v1.6.0
---
 pkgs/development/python-modules/exif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exif/default.nix b/pkgs/development/python-modules/exif/default.nix
index 14fbab220673..a7edde7e6d55 100644
--- a/pkgs/development/python-modules/exif/default.nix
+++ b/pkgs/development/python-modules/exif/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "exif";
-  version = "1.3.5";
+  version = "1.6.0";
   disabled = !isPy3k;
 
   src = fetchFromGitLab {
     owner = "TNThieding";
     repo = "exif";
     rev = "v${version}";
-    hash = "sha256-XSORawioXo8oPVZ3Jnxqa6GFIxnQZMT0vJitdmpBj0E=";
+    hash = "sha256-uiHL3m0C6+YnAHRLwzMCSzffrQsSyVcuem6FBtTLxek=";
   };
 
   propagatedBuildInputs = [ plum-py ];
