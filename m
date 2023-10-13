From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnetCorePackages: refactor aliases to microsoft naming scheme
Date: Fri, 13 Oct 2023 21:24:44 +0000
Message-ID: <260946.patch.2f2431864e59@nixpkgs.nixlore.dev>
In-Reply-To: <260946@nixpkgs.nixlore.dev>
References: <260946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260946/commits/2f2431864e598decc027b33b82af5d60bff7ddb7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad3a3d781f2f..37a253638224 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -917,9 +917,17 @@ with pkgs;
   dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
   dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-sdk-lts = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime-lts = dotnetCorePackages.runtime_6_0;
+  dotnet-aspnetcore-lts = dotnetCorePackages.aspnetcore_6_0;
+
+  dotnet-sdk = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime = dotnetCorePackages.runtime_7_0;
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_7_0;
+
+  dotnet-sdk-preview = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime-preview = dotnetCorePackages.runtime_8_0;
+  dotnet-aspnetcore-preview = dotnetCorePackages.aspnetcore_8_0;
 
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
