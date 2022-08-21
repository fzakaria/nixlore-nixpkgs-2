From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: 16.3 -> 16.3.1
Date: Sun, 21 Aug 2022 22:17:52 +0000
Message-ID: <187795.patch.e005217333d5@nixpkgs.nixlore.dev>
In-Reply-To: <187795@nixpkgs.nixlore.dev>
References: <187795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187795/commits/e005217333d5d6a43b56d3e1234accaaaf233904
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 915e48686dfd..ba2050e41b84 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.3";
+  version = "16.3.1";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-3CmPqb+x2ouPT3AmSiIj/fCyQLfGrFNwZIi+Ayr5Qr4=";
+    sha256 = "sha256-0SkTIpCnoEbu1sOagYjHBHj1I3EgLwJ8sYxWqnJGYLc=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
