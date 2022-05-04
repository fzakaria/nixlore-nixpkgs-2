From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: unstable-2022-04-23 -> unstable-2022-11-16
Date: Wed, 04 May 2022 07:17:57 +0000
Message-ID: <171500.patch.05e6e6182b71@nixpkgs.nixlore.dev>
In-Reply-To: <171500@nixpkgs.nixlore.dev>
References: <171500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171500/commits/05e6e6182b71970cfa6580330035f1de299f394d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/moonraker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
index c46568d24da1..99e3f1924c6d 100644
--- a/pkgs/servers/moonraker/default.nix
+++ b/pkgs/servers/moonraker/default.nix
@@ -20,13 +20,13 @@ let
   ]);
 in stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "unstable-2022-04-23";
+  version = "unstable-2022-11-16";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "cd520ba91728abb5a3d959269fbd8e4f40d1eb0b";
-    sha256 = "sha256-sopX9t+LjYldx+syKwU3I0x/VYy4hLyXfitG0uumayE=";
+    rev = "e628b243c2bb15d1a831ab107e7cd27ef8a0d302";
+    sha256 = "sha256-+hseBB6ZmGx58Lspm3lL9NxOoDOoLxXjNDSAjb2h9r0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
