From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] dotnet: add windows RIDs to systemToDotnetRid
Date: Mon, 03 Oct 2022 19:33:50 +0000
Message-ID: <194276.patch.627cbab3f4ef@nixpkgs.nixlore.dev>
In-Reply-To: <194276@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276/commits/627cbab3f4ef8c784335d79999bdfadfba015f9a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index aa29ab80ac89..c2cb6eb37823 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -19,6 +19,8 @@ let
     "aarch64-linux" = "linux-arm64";
     "x86_64-darwin" = "osx-x64";
     "aarch64-darwin" = "osx-arm64";
+    "x86_64-windows" = "win-x64";
+    "i686-windows" = "win-x86";
   };
 
   # Convert a "stdenv.hostPlatform.system" to a dotnet RID
