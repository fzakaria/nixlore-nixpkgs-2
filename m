From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotools: 0.53.0 -> 0.54.0
Date: Sun, 13 Dec 2026 15:23:18 +0000
Message-ID: <601895.patch.0be115d33809@nixpkgs.nixlore.dev>
In-Reply-To: <601895@nixpkgs.nixlore.dev>
References: <601895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601895/commits/0be115d33809953fa4ff1f0ed5eb0a3efb0c355b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index d196cc04ac58..b0b23ac7c83d 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotools";
-  version = "0.53.0";
+  version = "0.54.0";
 
   # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is too basic to browse
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Iyx5KuCqePmn2gbSEcoiTWiFQu4iT5rWvV0jnMbR9Y4=";
+    hash = "sha256-5+ZZYg/j7cvEasHwXkRipOuZVGIx+48DvkqZlppu3VA=";
   };
 
-  vendorHash = "sha256-sxzCiyFzZJh8KXpTd+cxM+Uh2GYhSMpx3d4hkTotESU=";
+  vendorHash = "sha256-J0I8WVEqAVUxuDObAwu/dGxdc0/sBKIB06+jStEHHbo=";
 
   nativeBuildInputs = [ makeWrapper ];
 
