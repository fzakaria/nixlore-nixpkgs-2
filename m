From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gate: 0.83.4 -> 0.84.0
Date: Sun, 13 Dec 2026 13:04:58 +0000
Message-ID: <601844.patch.ffee9c167325@nixpkgs.nixlore.dev>
In-Reply-To: <601844@nixpkgs.nixlore.dev>
References: <601844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601844/commits/ffee9c167325b564257f33185697ae6a4534b9fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
index 4158f87bbb77..934da97cfeb4 100644
--- a/pkgs/by-name/ga/gate/package.nix
+++ b/pkgs/by-name/ga/gate/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gate";
-  version = "0.83.4";
+  version = "0.84.0";
 
   src = fetchFromGitHub {
     owner = "minekube";
     repo = "gate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V5A3RjiZ3D0qd3Ki1h/TC/8GouMTO+QFLNDbF0ZZNnY=";
+    hash = "sha256-Oc0iNC5WHjU4TvsEzL6UZgsGgouVNcmPih1fV1q2FJ4=";
   };
 
   # go mod vendor fails on geyserlite and vialite: their optional //go:embed assets
