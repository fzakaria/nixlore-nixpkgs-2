From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/networking/instant-messengers/vk-cli/default.nix
Date: Thu, 01 Jul 2021 16:54:54 +0000
Message-ID: <128906.patch.e0de6acfc3d8@nixpkgs.nixlore.dev>
In-Reply-To: <128906@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906/commits/e0de6acfc3d80443804987cec78da56da89e5ffa
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/vk-cli/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
index 9b155f5e763d..297b304ffa6a 100644
--- a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
+++ b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
@@ -41,8 +41,8 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     patchelf $out/bin/vk-cli \
-    --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-    --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"
   '';
 
   meta = with lib; {
