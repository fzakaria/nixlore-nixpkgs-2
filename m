From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: 0.12.2 -> 1.0.1
Date: Fri, 27 Aug 2021 01:34:55 +0000
Message-ID: <135845.patch.5482fb02bcaf@nixpkgs.nixlore.dev>
In-Reply-To: <135845@nixpkgs.nixlore.dev>
References: <135845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135845/commits/5482fb02bcaf6202fe1aec3e7216b65c54f5c3d6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pueue/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pueue/default.nix b/pkgs/applications/misc/pueue/default.nix
index 298307b58f91..5b0db1e3e49a 100644
--- a/pkgs/applications/misc/pueue/default.nix
+++ b/pkgs/applications/misc/pueue/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pueue";
-  version = "0.12.2";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Nukesor";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-umVIMboKG6cZ1JOcfhOEZTQwPLxC2LdlGUa4U6LXh/g=";
+    sha256 = "sha256-DX+qzNsVsQ4AtIl05GWu7Mb6qnV4r7GQc1Ot/86n/y8=";
   };
 
-  cargoSha256 = "sha256-nppwwO0dBXYG/ZJMNWGnl7J77GDI7+NV8QAmfcbpJD4=";
+  cargoSha256 = "sha256-0QyRGZbzObo5Kho/B2775DsDNfICg1YKPLb1eZqtUjg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
