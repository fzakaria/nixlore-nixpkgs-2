From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] [WIP] update darwin stubs for no-prelink
Date: Tue, 19 Jul 2022 14:08:41 +0000
Message-ID: <182094.patch.e91420620324@nixpkgs.nixlore.dev>
In-Reply-To: <182094@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094/commits/e91420620324e14ec89c29aeaa3062015e313a3a
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also includes the aliases/
---
 pkgs/os-specific/darwin/darwin-stubs/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/darwin-stubs/default.nix b/pkgs/os-specific/darwin/darwin-stubs/default.nix
index 6e3439455cce..48946875afa2 100644
--- a/pkgs/os-specific/darwin/darwin-stubs/default.nix
+++ b/pkgs/os-specific/darwin/darwin-stubs/default.nix
@@ -4,10 +4,7 @@ stdenvNoCC.mkDerivation {
   pname = "darwin-stubs";
   version = "10.12";
 
-  src = fetchurl {
-    url = "https://github.com/NixOS/darwin-stubs/releases/download/v20201216/10.12.tar.gz";
-    sha256 = "1fyd3xig7brkzlzp0ql7vyfj5sp8iy56kgp548mvicqdyw92adgm";
-  };
+  src = ~/src/darwin-stubs/stubs-10.12.tar.gz;
 
   dontBuild = true;
 
