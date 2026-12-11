From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] sccache: add anish to maintainers
Date: Fri, 11 Dec 2026 23:23:24 +0000
Message-ID: <601084.patch.b131b75079e1@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/b131b75079e1ddc8fe94f7308bf4a8e42bc80fb9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index d7e9e452c5d0..cf2757d6c589 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mozilla/sccache/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       doronbehar
+      anish
     ];
     license = lib.licenses.asl20;
   };
