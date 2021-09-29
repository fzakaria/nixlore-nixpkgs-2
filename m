From: "Astrid Yu" <astrid@astrid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-manager: 2021-03-21 -> 2021-09-13
Date: Wed, 29 Sep 2021 23:57:46 +0000
Message-ID: <139980.patch.f850a4797ea6@nixpkgs.nixlore.dev>
In-Reply-To: <139980@nixpkgs.nixlore.dev>
References: <139980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139980/commits/f850a4797ea6b4a292be7b402a9dd600a2e53496
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/home-manager/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index db60d5e8429e..6ea41f68d9f1 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -6,13 +6,13 @@
 stdenv.mkDerivation rec {
 
   pname = "home-manager";
-  version = "2021-03-21";
+  version = "2021-09-13";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "home-manager";
-    rev = "ddcd476603dfd3388b1dc8234fa9d550156a51f5";
-    sha256 = "sha256-E6ABXtzw6bHmrIirB1sJL6S2MEa3sfcvRLzRa92frCo=";
+    rev = "7d9ba15214004c979d2c8733f8be12ce6502cf8a";
+    sha256 = "sha256-u2E/wstadWNcn6vOIoK1xY86QPOzzBZQfT1FbePfdaI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
