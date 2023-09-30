From: =?utf-8?q?Antti_Ker=C3=A4nen?= <detegr@rbx.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] azure-functions-core-tools: 4.0.5413 -> 4.0.5441
Date: Sat, 30 Sep 2023 14:11:14 +0000
Message-ID: <258202.patch.9180c5714341@nixpkgs.nixlore.dev>
In-Reply-To: <258202@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202/commits/9180c5714341293a3fbcae409c3ba8af9e28cedd
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/azure-functions-core-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index 2c11dc09e6c7..7facd7736de9 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -7,12 +7,12 @@
   dotnetCorePackages,
 }:
 let
-  version = "4.0.5413";
+  version = "4.0.5441";
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-functions-core-tools";
     rev = version;
-    sha256 = "sha256-/lkEjHcbJC5J2yeoOnTKV4PCU6YcKe7xL6jpHm0f7H8=";
+    sha256 = "sha256-S5NHAirnv6cXIRoDu3DTOqoSnt6blHVXxSLOoO9COBM=";
   };
   gozip = buildGoModule {
     pname = "gozip";
