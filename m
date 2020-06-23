From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos-generate-config: cleanups
Date: Tue, 23 Jun 2020 12:18:21 +0000
Message-ID: <91353.patch.4dd5b0620e35@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353/commits/4dd5b0620e35c64f93713d4dd4c3e6b4d5ff64c3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config/default.nix b/nixos/modules/installer/tools/nixos-generate-config/default.nix
index 07c3a47aacbe..99c0d44b7604 100644
--- a/nixos/modules/installer/tools/nixos-generate-config/default.nix
+++ b/nixos/modules/installer/tools/nixos-generate-config/default.nix
@@ -3,7 +3,7 @@ with import <nixpkgs> {};
 let
   # FIXME:
   # move nixos-generate-config manpages out of this since users can disable manpages
-  # and updating manpages generates unnecessary rebuilds.
+  # and updating manpages generate unnecessary rebuild of this package itself.
   nixos-manpages = (import <nixpkgs/nixos> {}).config.system.build.manual.manpages;
   vendoredCrates =
     let
