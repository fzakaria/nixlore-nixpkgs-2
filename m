From: "Osama Rebach" <osamarebach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update package-build: 35017a2 -> c3c535e
Date: Sun, 18 Sep 2022 10:00:05 +0000
Message-ID: <191769.patch.b82454134d37@nixpkgs.nixlore.dev>
In-Reply-To: <191769@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769/commits/b82454134d373fc2ac02b64c1518df2a3ccc5992
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/melpa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
index 924e6d95f14a..53cfa8e75bd3 100644
--- a/pkgs/build-support/emacs/melpa.nix
+++ b/pkgs/build-support/emacs/melpa.nix
@@ -38,8 +38,8 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
   packageBuild = fetchFromGitHub {
     owner = "melpa";
     repo = "package-build";
-    rev = "35017a2d87376c70c3239f48bdbac7efca85aa10";
-    sha256 = "07hdmam85452v4r2vaabj1qfyami1hgbh0jgj9dcwbkpr0y1gvqj";
+    rev = "c3c535e93d9dc92acd21ebc4b15016b5c3b90e7d";
+    sha256 = "17z0wbqdd6fspbj43yq8biff6wfggk74xgnaf1xx6ynsp1i74is5";
   };
 
   elpa2nix = ./elpa2nix.el;
