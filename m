From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: fix version
Date: Thu, 02 Mar 2023 14:57:10 +0000
Message-ID: <219185.patch.26cb599014ac@nixpkgs.nixlore.dev>
In-Reply-To: <219185@nixpkgs.nixlore.dev>
References: <219185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219185/commits/26cb599014acb4d480ec01d8f0b7750b596c5800
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/fwupd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index 335b848595ba..331492b2d30f 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -124,7 +124,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "1.8.10";
+  version = "1.8.12";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
