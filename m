From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/package-management/nix/default.nix
Date: Sat, 27 Feb 2021 22:57:19 +0000
Message-ID: <114602.patch.ec3db35aaa3a@nixpkgs.nixlore.dev>
In-Reply-To: <114602@nixpkgs.nixlore.dev>
References: <114602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114602/commits/ec3db35aaa3a4a849b53624a9f0827d326e0a2fe
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 365e117f5ddd..5244cf22f410 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -10,7 +10,7 @@ let
 
 common =
   { lib, stdenv, perl, curl, bzip2, sqlite, openssl ? null, xz
-  , bash, coreutils, utillinux, gzip, gnutar
+  , bash, coreutils, util-linux, gzip, gnutar
   , pkg-config, boehmgc, perlPackages, libsodium, brotli, boost, editline, nlohmann_json
   , autoreconfHook, autoconf-archive, bison, flex
   , jq, libarchive
