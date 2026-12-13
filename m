From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: 1.13.1.18209 -> 1.14.0.18819
Date: Sun, 13 Dec 2026 13:16:43 +0000
Message-ID: <601848.patch.4ba5a195c8c5@nixpkgs.nixlore.dev>
In-Reply-To: <601848@nixpkgs.nixlore.dev>
References: <601848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601848/commits/4ba5a195c8c5277ce368789e35d33e0752158ebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarqube-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
index b2d51955494b..88e9d5deb9c9 100644
--- a/pkgs/by-name/so/sonarqube-cli/package.nix
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sonarqube-cli";
-  version = "1.13.1.18209";
+  version = "1.14.0.18819";
 
   src =
     let
@@ -27,15 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-x86-64.bin";
-        hash = "sha256-suP6z2A4UUyEb3w8+it88KB2HIsFL8W3b+QkzfvJybc=";
+        hash = "sha256-xTtttyryOGVUpnD09tz4S0Sn55fBa60WhL8lRF5kWM0=";
       };
       aarch64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-arm64.bin";
-        hash = "sha256-zgGMjdps7xY0FqrXQtgZLFh8c6Ub1AvpRB9IeA8k80M=";
+        hash = "sha256-ORtTS3j9k1t5MHmt74dM5DC0TPf5R06txwyWcZYzGtA=";
       };
       aarch64-darwin = fetchurl {
         url = "${baseUrl}/macos/sonarqube-cli-${finalAttrs.version}-macos-arm64.bin";
-        hash = "sha256-9d4H6YCnhKFsU1rlHigW31lh4uzbE2IkFYvgh/Y+qeI=";
+        hash = "sha256-8AQlEkYG9rToJE1TbgcPC7zsHsNMTIZgx9KdHzwuYns=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
