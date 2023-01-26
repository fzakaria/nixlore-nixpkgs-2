From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "nixUnstable: bump to latest nix version"
Date: Thu, 26 Jan 2023 12:25:23 +0000
Message-ID: <212769.patch.2d39d4475f2d@nixpkgs.nixlore.dev>
In-Reply-To: <212769@nixpkgs.nixlore.dev>
References: <212769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212769/commits/2d39d4475f2d25a5da4a0601f504a294fb7da2ad
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 523e62005a859bf1afe72f6b9ad2aec7b8ddb2ff.
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 8f43b9b172ab..1534de533cbe 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -113,5 +113,5 @@ in lib.makeExtensible (self: {
 
   stable = self.nix_2_13;
 
-  unstable = self.nix_2_13;
+  unstable = self.stable;
 })
