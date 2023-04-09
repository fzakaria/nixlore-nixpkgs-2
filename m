From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] o: 2.58.0 -> 2.60.5
Date: Sun, 09 Apr 2023 14:10:47 +0000
Message-ID: <225427.patch.6b2b317f70a7@nixpkgs.nixlore.dev>
In-Reply-To: <225427@nixpkgs.nixlore.dev>
References: <225427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225427/commits/6b2b317f70a73b09df240a212a0feccb60f21195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/o/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/o/default.nix b/pkgs/applications/editors/o/default.nix
index 18654f3901e6..2415ddd28909 100644
--- a/pkgs/applications/editors/o/default.nix
+++ b/pkgs/applications/editors/o/default.nix
@@ -4,16 +4,16 @@
 
 buildGoModule rec {
   pname = "o";
-  version = "2.58.0";
+  version = "2.60.5";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "o";
     rev = "v${version}";
-    hash = "sha256-oYWlciTQ/4mm/gTSQEkD/xPeLfDjIAMksjj1DVodZW4=";
+    hash = "sha256-gCE4mrZXLFteZKUPDsAc1hS1I/WTns9I9oZE5bAF7fU=";
   };
 
-  vendorSha256 = null;
+  vendorHash = null;
 
   postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace Makefile \
