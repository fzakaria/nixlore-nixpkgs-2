From: "sbock" <mail@sbock.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pico-sdk: fix homepage link points to pkg source
Date: Sun, 13 Aug 2023 14:16:29 +0000
Message-ID: <248921.patch.5a5a16c3e073@nixpkgs.nixlore.dev>
In-Reply-To: <248921@nixpkgs.nixlore.dev>
References: <248921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248921/commits/5a5a16c3e073cf73f526febf3c86932f27b07242
X-GitHub-Login: 0xSbock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The homepage linked for the package differed from the actual package
source.
---
 pkgs/development/libraries/pico-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
index 12b4cb021c1f..cd860c3629f0 100644
--- a/pkgs/development/libraries/pico-sdk/default.nix
+++ b/pkgs/development/libraries/pico-sdk/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/raspberrypi/picotool";
+    homepage = "https://github.com/raspberrypi/pico-sdk";
     description = "SDK provides the headers, libraries and build system necessary to write programs for the RP2040-based devices";
     license = licenses.bsd3;
     maintainers = with maintainers; [ muscaln ];
