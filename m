From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] distrho-ports: fix version date
Date: Fri, 07 Aug 2026 01:27:06 +0000
Message-ID: <550063.patch.a0a94f108eaa@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/a0a94f108eaa10805948a95bf5423c7e0e698f0e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DISTRHO/DISTRHO-Ports/commit/d3b62da2e83c69b0866af5bb2e29ac78dc8014cf was made at 2025-09-14
---
 pkgs/by-name/di/distrho-ports/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 38e41ecb1e78..5a10ab23aab3 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "distrho-ports";
-  version = "2021-03-15-unstable-2025-08-15";
+  version = "2021-03-15-unstable-2025-09-14";
 
   src = fetchFromGitHub {
     owner = "DISTRHO";
