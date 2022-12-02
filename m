From: "Marcelo Amancio de Lima Santos" <contato.maxhero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waynergy: 0.0.13 -> 0.0.14
Date: Fri, 02 Dec 2022 11:32:57 +0000
Message-ID: <204091.patch.4acd8f01256f@nixpkgs.nixlore.dev>
In-Reply-To: <204091@nixpkgs.nixlore.dev>
References: <204091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204091/commits/4acd8f01256f4eca3f81918ec8e07c9c302a76de
X-GitHub-Login: themaxhero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/waynergy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/waynergy/default.nix b/pkgs/tools/wayland/waynergy/default.nix
index 7208334ea506..36ad2fd19b42 100644
--- a/pkgs/tools/wayland/waynergy/default.nix
+++ b/pkgs/tools/wayland/waynergy/default.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "waynergy";
-  version = "0.0.13";
+  version = "0.0.14";
 
   src = fetchFromGitHub {
     owner = "r-c-f";
     repo = "waynergy";
     rev = "v${version}";
-    hash = "sha256-eTY7tktUmoTZO3w9uP1P8cIz0mmFiWm5YFGVAS6JwwE=";
+    hash = "sha256-LtLZDYZGoKNPRZeceMf/ndbO1QfMLkfxHeAo1YNjmm4=";
   };
 
   depsBuildBuild = [ pkg-config ];
