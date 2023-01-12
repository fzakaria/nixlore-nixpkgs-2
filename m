From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fix comment
Date: Thu, 12 Jan 2023 19:47:37 +0000
Message-ID: <210416.patch.ef1979cb6430@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/ef1979cb643067a48da6ed03355ffd3675d9b8b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index ba037ad25da8..0b9f7cbf2914 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    # nix-shell -I nixpkgs=. '<nixpkgs>' -A ath9k-htc-blobless-firmware.passthru.update \
-    #  > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-${finalAttrs.version}.nix
+    # nix-shell -I nixpkgs=. '<nixpkgs>' -A ath9k-htc-blobless-firmware.passthru.update > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
+    # nix-shell -I nixpkgs=. '<nixpkgs>' -A ath9k-htc-blobless-firmware-unstable.passthru.update > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix
     update = stdenv.mkDerivation (finalAttrs: {
       name = "${finalAttrs.pname}-${finalAttrs.version}-update";
       extraHashes = "";
