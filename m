From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ombi: 4.10.2 -> 4.16.11
Date: Fri, 15 Apr 2022 07:26:05 +0000
Message-ID: <168758.patch.b595d73d3afd@nixpkgs.nixlore.dev>
In-Reply-To: <168758@nixpkgs.nixlore.dev>
References: <168758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168758/commits/b595d73d3afd18b6b7f5e730bf4ca277e76d1e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ombi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/ombi/default.nix b/pkgs/servers/ombi/default.nix
index a99349d8c0db..af38bff51e77 100644
--- a/pkgs/servers/ombi/default.nix
+++ b/pkgs/servers/ombi/default.nix
@@ -10,14 +10,14 @@ let
     "Unsupported system: ${stdenv.hostPlatform.system}");
 
   hash = {
-    x64-linux_hash = "sha256-O/dfLZst7RFnqDZj8UX6ejL2EBjGnCBY3e8JB3peRgY=";
-    arm64-linux_hash = "sha256-DkCOK1A7L1gMqY/XPIJFFz7qvUvxA6aJa24Hrh3dT/U=";
-    x64-osx_hash = "sha256-4N0/FTVhxUooauhh+7u527aViSBILiCb+a4cI17QTAg=";
+    x64-linux_hash = "sha256-BXO2BkRT0jUGMkVQsTWOvA7LtkZfP424h8HAZp2ujJk=";
+    arm64-linux_hash = "sha256-3LCKlp9qkC0SokvGyn24dk8nBNyd7+fYryu284Vlovw=";
+    x64-osx_hash = "sha256-4FZduT34b2E2OrreWg9QM88cPVsR/1i129qU3E89JWo=";
   }."${arch}-${os}_hash";
 
 in stdenv.mkDerivation rec {
   pname = "ombi";
-  version = "4.10.2";
+  version = "4.16.11";
 
   sourceRoot = ".";
 
