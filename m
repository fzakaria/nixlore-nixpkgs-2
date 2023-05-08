From: "Hugo Ludmann" <ludmann.h@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backports] netdata: from 1.36.1 to 1.37.1
Date: Mon, 08 May 2023 18:16:10 +0000
Message-ID: <230748.patch.b488ca0d4451@nixpkgs.nixlore.dev>
In-Reply-To: <230748@nixpkgs.nixlore.dev>
References: <230748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230748/commits/b488ca0d44516e4d09aa4787c177384eef42b495
X-GitHub-Login: HLudmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security / Patch updates:

- 2 security patches in 1.37.0: https://github.com/netdata/netdata/releases/tag/v1.37.0
- crash patches in 1.37.1: https://github.com/netdata/netdata/releases/tag/v1.37.1
---
 pkgs/tools/system/netdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index d27ebc4e2a64..ac84f095f36f 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -19,14 +19,14 @@ with lib;
 let
   go-d-plugin = callPackage ./go.d.plugin.nix {};
 in stdenv.mkDerivation rec {
-  version = "1.36.1";
+  version = "1.37.1";
   pname = "netdata";
 
   src = fetchFromGitHub {
     owner = "netdata";
     repo = "netdata";
     rev = "v${version}";
-    sha256 = "sha256-Msbzfcxq9hqerA9eXuMle+pAhDAAWWE/v0DKXgnhEnM=";
+    sha256-SsrdjFENPkI7Ed1gKt28sygJ5NgZ5un+5baIQ3Kv7yE=
     fetchSubmodules = true;
   };
 
