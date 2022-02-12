From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/uniffi-bindgen/default.nix
Date: Sat, 12 Feb 2022 18:47:01 +0000
Message-ID: <159617.patch.706a3c230527@nixpkgs.nixlore.dev>
In-Reply-To: <159617@nixpkgs.nixlore.dev>
References: <159617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159617/commits/706a3c2305276bb4a667ba5e0a6a82567e95144f
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Haupert <mail@vincent-haupert.de>
---
 pkgs/development/tools/uniffi-bindgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/uniffi-bindgen/default.nix b/pkgs/development/tools/uniffi-bindgen/default.nix
index 780d7728959a..03348729fcab 100644
--- a/pkgs/development/tools/uniffi-bindgen/default.nix
+++ b/pkgs/development/tools/uniffi-bindgen/default.nix
@@ -18,8 +18,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "uniffi-rs";
-    rev = "01a9266cef151e57b2d1f98f0dbfd524fc2c72ea"; # no tag for this release yet
-    sha256 = "sha256-7/3J77xMdx8xhrlUSpBQyU5uOKH6q/AnYA8kqEMJxRQ=";
+    rev = "v${version}";
+    hash = "sha256-EGyJrW0U/dnKT7OWgd8LehCyvj6mxud3QWbBVyhoK4Y=";
   };
 
   cargoPatches = [ ./cargo-lock.patch ];
