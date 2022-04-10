From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/48] powerdns: fix typo
Date: Sun, 10 Apr 2022 13:36:43 +0000
Message-ID: <168140.patch.6b7bd8d06e62@nixpkgs.nixlore.dev>
In-Reply-To: <168140@nixpkgs.nixlore.dev>
References: <168140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168140/commits/6b7bd8d06e627979dbf2c7b199f2e0437349ba4c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien@users.noreply.github.com>
---
 pkgs/servers/dns/pdns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index 45c15e7edf24..0cec5f6e7446 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
 
   # Configure phase requires 64-bit time_t even on 32-bit platforms.
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlaftorm.is32bit [
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.is32bit [
     "-D_TIME_BITS=64" "-D_FILE_OFFSET_BITS=64"
   ];
 
