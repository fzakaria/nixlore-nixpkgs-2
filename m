From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.9.22.0 -> 0.10.1.0
Date: Sun, 13 Dec 2026 19:49:03 +0000
Message-ID: <601982.patch.7760a214b618@nixpkgs.nixlore.dev>
In-Reply-To: <601982@nixpkgs.nixlore.dev>
References: <601982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601982/commits/7760a214b6182685fda9109b278d51ac838e858a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f25c90903976a408472c59820135a3f1843c3629)
---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index f7fedb8b95c1..baaacdfa807d 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.22.0",
-  hash ? "sha256-hQLyYRY3czwGBRszRsYuueOZfCd6j7PinYlbXQRb0Ho=",
+  version ? "0.10.1.0",
+  hash ? "sha256-4eDMt9vWAVnH9TTL+qsPfh7mgaaf0D6opaxSZ9iRN0Y=",
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
