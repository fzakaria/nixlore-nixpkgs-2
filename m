From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebas@zaffarano.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: 0.22.0 -> 0.30.2
Date: Thu, 23 Feb 2023 07:15:04 +0000
Message-ID: <217809.patch.3aff532889af@nixpkgs.nixlore.dev>
In-Reply-To: <217809@nixpkgs.nixlore.dev>
References: <217809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217809/commits/3aff532889af4ffa345c7d60469cf7aeeb550f6d
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config file has breaking changes, see:
https://github.com/greshake/i3status-rust/blob/master/NEWS.md
---
 pkgs/applications/window-managers/i3/status-rust.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index d36ac492f985..3d079d1e08a1 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "i3status-rust";
-  version = "0.22.0";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "greshake";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-9Fp5k14QkV1CwLSL1nUUu6NYIpjfvI9vNJRYNqvyr3M=";
+    sha256 = "sha256-XKv5lUOrsohJcR3tau+QZzwCX4jIBDbXAB4DoQBOeaQ=";
   };
 
-  cargoSha256 = "sha256-MzosatZ4yPHAdANqOBPVW2wpjnojLo9B9N9o4DtU0Iw=";
+  cargoSha256 = "sha256-dN43At0gm/QE3FG6a89c8Caz34tMWgDCLy6mwPOZBKw=";
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
 
