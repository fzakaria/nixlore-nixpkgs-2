From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] dirt: fix version date
Date: Fri, 07 Aug 2026 01:26:32 +0000
Message-ID: <550063.patch.0bfbc4a74d7f@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/0bfbc4a74d7fec1971332fef47045e690c1cc316
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tidalcycles/Dirt/commit/4edc6192da3508fecb9f2e26bb0370cdeb6c4166 was made at 2025-01-21
---
 pkgs/by-name/di/dirt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dirt/package.nix b/pkgs/by-name/di/dirt/package.nix
index cb6d240242ab..8d9b3cc80de0 100644
--- a/pkgs/by-name/di/dirt/package.nix
+++ b/pkgs/by-name/di/dirt/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "dirt";
-  version = "0-unstable-2025-03-30";
+  version = "0-unstable-2025-01-21";
 
   src = fetchFromGitHub {
     repo = "Dirt";
