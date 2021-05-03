From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bucklespring: unstable-2021-01-21 -> 1.5.0
Date: Mon, 03 May 2021 13:16:46 +0000
Message-ID: <121592.patch.fc6fc69ae706@nixpkgs.nixlore.dev>
In-Reply-To: <121592@nixpkgs.nixlore.dev>
References: <121592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121592/commits/fc6fc69ae7069ae43091e5baa69f6031267d0c1e
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2021-01-21 was tagged
---
 pkgs/applications/audio/bucklespring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
index 8b1432c5ae80..ee363c5c32e5 100644
--- a/pkgs/applications/audio/bucklespring/default.nix
+++ b/pkgs/applications/audio/bucklespring/default.nix
@@ -19,12 +19,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bucklespring";
-  version = "unstable-2021-01-21";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "zevv";
     repo = pname;
-    rev = "d63100c4561dd7c57efe6440c12fa8d9e9604145";
+    rev = version;
     sha256 = "114dib4npb7r1z2zd1fwsx71xbf9r6psxqd7n7590cwz1w3r51mz";
   };
 
