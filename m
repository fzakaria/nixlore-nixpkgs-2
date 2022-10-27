From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages: Stop recursing into package set
Date: Thu, 27 Oct 2022 08:08:07 +0000
Message-ID: <198024.patch.ef84fc19bdfa@nixpkgs.nixlore.dev>
In-Reply-To: <198024@nixpkgs.nixlore.dev>
References: <198024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198024/commits/ef84fc19bdfa635bb40b0b907094f0c37d424abd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For NixOS 23.05 we are shifting support away from 3.9 and towards 3.10
and 3.11.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b2e4a5a2457..e0128a312dbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16283,7 +16283,7 @@ with pkgs;
   python27Packages = python27.pkgs;
   python37Packages = python37.pkgs;
   python38Packages = python38.pkgs;
-  python39Packages = recurseIntoAttrs python39.pkgs;
+  python39Packages = python39.pkgs;
   python310Packages = recurseIntoAttrs python310.pkgs;
   python311Packages = python311.pkgs;
   python312Packages = python312.pkgs;
