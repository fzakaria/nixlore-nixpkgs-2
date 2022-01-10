From: "Sahan Reddy" <38165247+kfajdsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stm32cubemx: 6.2.1 -> 6.4.0
Date: Mon, 10 Jan 2022 20:17:02 +0000
Message-ID: <154325.patch.32ddce4be21b@nixpkgs.nixlore.dev>
In-Reply-To: <154325@nixpkgs.nixlore.dev>
References: <154325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154325/commits/32ddce4be21bf0b809cd2057d541473e14c18005
X-GitHub-Login: kfajdsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/stm32/stm32cubemx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
index bca4f87f9a55..a9682addbbfe 100644
--- a/pkgs/development/embedded/stm32/stm32cubemx/default.nix
+++ b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
@@ -9,7 +9,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "stm32cubemx";
-  version = "6.2.1";
+  version = "6.4.0";
 
   src = fetchzip {
     url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${builtins.replaceStrings ["."] [""] version}-lin.zip";
