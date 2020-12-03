From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] configuration template: add hint to install editor
Date: Thu, 03 Dec 2020 07:13:36 +0000
Message-ID: <105771.patch.83e52ecba189@nixpkgs.nixlore.dev>
In-Reply-To: <105771@nixpkgs.nixlore.dev>
References: <105771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105771/commits/83e52ecba189fce0145a9c05931b59a64acc6f79
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #25376
---
 nixos/modules/installer/tools/tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 0582812f92d2..96352d599418 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -170,6 +170,7 @@ in
         # List packages installed in system profile. To search, run:
         # \$ nix search wget
         # environment.systemPackages = with pkgs; [
+        #   nano # don't forget to add an editor to edit configuration.nix!
         #   wget vim
         #   firefox
         # ];
