From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steeloverseer: 2.1.0.0 -> 2.1.0.1
Date: Tue, 29 Nov 2022 07:42:36 +0000
Message-ID: <203566.patch.a1d12f91d62f@nixpkgs.nixlore.dev>
In-Reply-To: <203566@nixpkgs.nixlore.dev>
References: <203566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203566/commits/a1d12f91d62f18c061fdab885742af3ad5997466
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml                | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix    | 9 ++++-----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 89a0bdf77fa1..96262b20f411 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4867,7 +4867,6 @@ broken-packages:
   - stdf
   - stdio
   - steambrowser
-  - steeloverseer
   - stego-uuid
   - stemmer
   - stemmer-german
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b32900944af0..15995074f9da 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -270921,10 +270921,9 @@ self: {
      }:
      mkDerivation {
        pname = "steeloverseer";
-       version = "2.1.0.0";
-       sha256 = "1l2pfk6fdnc2ssmcjmwj8w5wfk6ra4n880nbxr670kzrlnr2vqg1";
-       revision = "1";
-       editedCabalFile = "0vb2k7c02gmnn03zq84pb9ycsl8nkahkddwzn3nh0jsgb2jc9pln";
+       version = "2.1.0.1";
+       sha256 = "1h5srmsv9145iqpnb6r71xg19gwmycgqmvpd8rp4hz3i7knnk1h2";
+       revision = "0";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
@@ -270945,7 +270944,7 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "sos";
-       broken = true;
+       broken = false;
      }) {};
 
   "stego-uuid" = callPackage
