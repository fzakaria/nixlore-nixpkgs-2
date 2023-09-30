From: =?utf-8?q?Antti_Ker=C3=A4nen?= <detegr@rbx.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] azure-functions-core-tools: 4.0.5348 -> 4.0.5390
Date: Sat, 30 Sep 2023 14:11:12 +0000
Message-ID: <258202.patch.f217e4759137@nixpkgs.nixlore.dev>
In-Reply-To: <258202@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202/commits/f217e47591376a4da59e0d8a1377489a51e06ad2
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/azure-functions-core-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index f1bc49a13de2..72277858bf47 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -7,12 +7,12 @@
   dotnetCorePackages,
 }:
 let
-  version = "4.0.5348";
+  version = "4.0.5390";
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-functions-core-tools";
     rev = version;
-    sha256 = "sha256-XrUE8MSnxD/qnsHjpBYcot1jbOHTYUhGdvRLwG3eN/g=";
+    sha256 = "sha256-pbhtixJh585gHTJeqtYedQzC5/LL/Pzu5JlC9cWVW18=";
   };
   gozip = buildGoModule {
     pname = "gozip";
