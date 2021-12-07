From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcint: 4.4.6 -> 5.0.0
Date: Tue, 07 Dec 2021 10:09:24 +0000
Message-ID: <149320.patch.6ce173c4302b@nixpkgs.nixlore.dev>
In-Reply-To: <149320@nixpkgs.nixlore.dev>
References: <149320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149320/commits/6ce173c4302bfa924cb6f3a6324a42ec7a3d7f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
index 1ff5eb338a9e..8dcc6cae7c8d 100644
--- a/pkgs/development/libraries/libcint/default.nix
+++ b/pkgs/development/libraries/libcint/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libcint";
-  version = "4.4.6";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "sunqm";
     repo = "libcint";
     rev = "v${version}";
-    sha256 = "sha256-eWUuORMZs6Bl/zFGYZkpgNAgJPIei+k0cQoWl+v+zxo=";
+    sha256 = "sha256-1uVwDO1GYuEkP9PdtgnFiISEhhvsBeq/NOPwjFhCrWY=";
   };
 
   nativeBuildInputs = [ cmake ];
