From: "charukiewicz" <charukiewicz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] version bumps of hledger, hledger-lib, hledger-ui, and hledger-web from v1.19 to v1.19.1
Date: Tue, 15 Sep 2020 01:43:38 +0000
Message-ID: <98019.patch.434540dbcda8@nixpkgs.nixlore.dev>
In-Reply-To: <98019@nixpkgs.nixlore.dev>
References: <98019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98019/commits/434540dbcda81e5aaea589274cb29c56737978e0
X-GitHub-Login: charukiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 513ef0fc21cb..52e8dd66a045 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -126795,8 +126795,8 @@ self: {
      }:
      mkDerivation {
        pname = "hledger";
-       version = "1.19";
-       sha256 = "0kbvdpplc7h2xi1kzyk78wnmdxa32psn8swgk1apyzz36m03pax1";
+       version = "1.19.1";
+       sha256 = "0wfsyf2q1kf90mj3lxs0m5ghj153axmpkc8xfy12vkz5imnyphfm";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -126992,8 +126992,8 @@ self: {
      }:
      mkDerivation {
        pname = "hledger-lib";
-       version = "1.19";
-       sha256 = "0asg5zxi664p1csjs70c40jnrq8z4fhawbjm0v6sl8sbx7pn1rj1";
+       version = "1.19.1";
+       sha256 = "0py11011r358nmnvwwkc8mlx6mpy36jm8sqlr4i8ihx3x0zjdgya";
        libraryHaskellDepends = [
          aeson aeson-pretty ansi-terminal array base base-compat-batteries
          blaze-markup bytestring call-stack cassava cassava-megaparsec
@@ -127069,8 +127069,8 @@ self: {
      }:
      mkDerivation {
        pname = "hledger-ui";
-       version = "1.19";
-       sha256 = "1xi67k28b63cbg38771dqncwdh6qrcnb0gr31r5hwkglznk3ajss";
+       version = "1.19.1";
+       sha256 = "17iz82jr89qxfd7j6q16w2jjr38mb7d94p3rbp0ks01bf4rlq5fl";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
@@ -127117,8 +127117,8 @@ self: {
      }:
      mkDerivation {
        pname = "hledger-web";
-       version = "1.19";
-       sha256 = "1nmacg23smaagfwzr7qwnlwiswdr4gb8zkscgxkiyfl5z97gy58y";
+       version = "1.19.1";
+       sha256 = "03wak0dgxhf7y2mc2az4xcypgz1z1lf65vn6kj98z063pmlwp1b0";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
