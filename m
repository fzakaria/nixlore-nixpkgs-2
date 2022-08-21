From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddnet: 16.2.2 -> 16.3
Date: Sun, 21 Aug 2022 22:17:51 +0000
Message-ID: <187795.patch.ca780fa58e56@nixpkgs.nixlore.dev>
In-Reply-To: <187795@nixpkgs.nixlore.dev>
References: <187795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187795/commits/ca780fa58e564bca1d4923c665ed23906fc562f3
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 33b8ca4f0e9d..915e48686dfd 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.2.2";
+  version = "16.3";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-MrCPMtWdEsWUuvKaPWZK4Mh6nhPcKpsxkFKkWugdz8A=";
+    sha256 = "sha256-3CmPqb+x2ouPT3AmSiIj/fCyQLfGrFNwZIi+Ayr5Qr4=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
