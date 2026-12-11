From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] sccache: base description on upstream's README
Date: Fri, 11 Dec 2026 23:23:27 +0000
Message-ID: <601084.patch.caf7e334fa47@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/caf7e334fa47d256e88bfc19e963e8d66c327707
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index ff4a10c3df5f..58dd38cb9150 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Ccache with Cloud Storage";
+    description = "Compilation cache with local and cloud storage backends";
     mainProgram = "sccache";
     homepage = "https://github.com/mozilla/sccache";
     changelog = "https://github.com/mozilla/sccache/releases/tag/${finalAttrs.src.tag}";
