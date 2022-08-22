From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] lua-packages.nix: remove unused args
Date: Mon, 22 Aug 2022 23:32:34 +0000
Message-ID: <187934.patch.f0ba59156ff7@nixpkgs.nixlore.dev>
In-Reply-To: <187934@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934/commits/f0ba59156ff76082ba5c9aebd8247a0b3eb6cee3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 2598fd314fee..bea7c8142f1c 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -8,20 +8,7 @@
 { fetchurl
 , stdenv
 , lua
-, unzip
 , pkg-config
-, pcre
-, oniguruma
-, gnulib
-, tre
-, glibc
-, sqlite
-, openssl
-, expat
-, autoreconfHook
-, gnum4
-, postgresql
-, cyrus_sasl
 , fetchFromGitHub
 , which
 , writeText
