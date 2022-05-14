From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2: separateDebugInfo = true
Date: Sat, 14 May 2022 17:00:52 +0000
Message-ID: <173057.patch.7a32e42b96ab@nixpkgs.nixlore.dev>
In-Reply-To: <173057@nixpkgs.nixlore.dev>
References: <173057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173057/commits/7a32e42b96abe43e814575be9aced505bc86c41e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/2.0x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index 745689e312fe..f45116ddf227 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "all" ];
 
+  separateDebugInfo = true;
+
   # Work around a bug in the generated flex lexer (upstream flex bug?)
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
