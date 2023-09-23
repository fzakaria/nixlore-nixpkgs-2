From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ffcv: sha256 -> hash
Date: Sat, 23 Sep 2023 11:30:50 +0000
Message-ID: <256875.patch.4db135ddc349@nixpkgs.nixlore.dev>
In-Reply-To: <256875@nixpkgs.nixlore.dev>
References: <256875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256875/commits/4db135ddc349fa738a8800f0c35a8ecdefaecb61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffcv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
index c18b5d1f6504..861f2d020190 100644
--- a/pkgs/development/python-modules/ffcv/default.nix
+++ b/pkgs/development/python-modules/ffcv/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "libffcv";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";
+    hash = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";
   };
 
   # See https://github.com/libffcv/ffcv/issues/159.
