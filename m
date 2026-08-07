From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] gnuradioPackages.gr-difi: fix version date
Date: Fri, 07 Aug 2026 01:27:20 +0000
Message-ID: <550063.patch.f51139218c9e@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/f51139218c9e67deded3131dc7b0497ce38cc092
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DIFI-Consortium/gr-difi/commit/330dd7f245f840903d034603850222a08c5a7c66 was made at 2025-08-26
---
 pkgs/development/gnuradio-modules/gr-difi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/gnuradio-modules/gr-difi/default.nix b/pkgs/development/gnuradio-modules/gr-difi/default.nix
index 2c6835de897b..69f627e9dea0 100644
--- a/pkgs/development/gnuradio-modules/gr-difi/default.nix
+++ b/pkgs/development/gnuradio-modules/gr-difi/default.nix
@@ -14,7 +14,7 @@
 
 mkDerivation {
   pname = "gr-difi";
-  version = "0-unstable-2025-08-16";
+  version = "0-unstable-2025-08-26";
 
   src = fetchFromGitHub {
     owner = "DIFI-Consortium";
