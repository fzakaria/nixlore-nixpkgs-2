From: "Wolfgang Senfter" <w.senfter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: updated coreclr changed version from release/7.0 to v7.0.4
Date: Thu, 16 Mar 2023 07:29:10 +0000
Message-ID: <221438.patch.ca3d39623c53@nixpkgs.nixlore.dev>
In-Reply-To: <221438@nixpkgs.nixlore.dev>
References: <221438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221438/commits/ca3d39623c53420339f6b1c6bde016451b50f927
X-GitHub-Login: SilverCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/netcoredbg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
index d4a167b75111..9775239ed1ef 100644
--- a/pkgs/development/tools/misc/netcoredbg/default.nix
+++ b/pkgs/development/tools/misc/netcoredbg/default.nix
@@ -4,12 +4,12 @@ let
   version = "2.2.0-961";
   hash = "0gbjm8x40hzf787kccfxqb2wdgfks81f6hzr6rrmid42s4bfs5w7";
 
-  coreclr-version = "release/7.0";
+  coreclr-version = "v7.0.4";
   coreclr-src = fetchFromGitHub {
     owner = "dotnet";
     repo = "runtime";
     rev = coreclr-version;
-    sha256 = "sha256-kBYb0Uw1IzDTpsEyd02/5sliVHoLmZdGnpybneV0u7U=";
+    sha256 = "sha256-gPl9sfn3eL3AUli1gdPizDK4lciTJ1ImBcics5BA63M=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_7_0;
