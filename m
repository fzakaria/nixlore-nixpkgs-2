From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dqlite: 1.5.0 -> 1.6.0
Date: Fri, 29 Jan 2021 15:32:55 +0000
Message-ID: <111170.patch.42482e025c5d@nixpkgs.nixlore.dev>
In-Reply-To: <111170@nixpkgs.nixlore.dev>
References: <111170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111170/commits/42482e025c5d5860fe90b585ee61a3ab5a039fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dqlite/default.nix b/pkgs/development/libraries/dqlite/default.nix
index 8f67259989b8..27850f72f454 100644
--- a/pkgs/development/libraries/dqlite/default.nix
+++ b/pkgs/development/libraries/dqlite/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dqlite";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0h7ypigj1b6xbspzc35y89jkp84v8rqiv9qgkyqlqylr7mcw952a";
+    sha256 = "sha256-Savy919boHqR3D3JfKsuZDMRQYJ1Yjfy7oA3w/L+dT4=";
   };
 
   nativeBuildInputs = [ autoreconfHook file pkg-config ];
