From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/installer: add missing dependency to image
Date: Fri, 22 Apr 2022 19:28:39 +0000
Message-ID: <169842.patch.ed3cc9672ad5@nixpkgs.nixlore.dev>
In-Reply-To: <169842@nixpkgs.nixlore.dev>
References: <169842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169842/commits/ed3cc9672ad507ca4d00e15b35f3d24edd1dff6c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks nixosTests.installer.simple.
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 30a5b5c45b36..364c69fcf09a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -313,6 +313,7 @@ let
             docbook5
             docbook_xsl_ns
             kmod.dev
+            libarchive.dev
             libxml2.bin
             libxslt.bin
             nixos-artwork.wallpapers.simple-dark-gray-bottom
