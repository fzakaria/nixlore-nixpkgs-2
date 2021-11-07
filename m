From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/misc/indent/default.nix
Date: Sun, 07 Nov 2021 01:34:37 +0000
Message-ID: <144957.patch.4802e8085d2f@nixpkgs.nixlore.dev>
In-Reply-To: <144957@nixpkgs.nixlore.dev>
References: <144957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144957/commits/4802e8085d2ffe3f3b6c0b8321d70ad34aff2ba2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/development/tools/misc/indent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/indent/default.nix b/pkgs/development/tools/misc/indent/default.nix
index b6b9cdd305c5..ce8ce9d8a48b 100644
--- a/pkgs/development/tools/misc/indent/default.nix
+++ b/pkgs/development/tools/misc/indent/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   patches = [ ./darwin.patch ];
   makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
 
+  strictDeps = true;
   nativeBuildInputs = [ texinfo ];
   pkgsBuildBuild = [ buildPackages.stdenv.cc ]; # needed when cross-compiling
 
