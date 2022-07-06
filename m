From: "Heinz Deinhart" <w_github@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet 16.1 -> 16.2
Date: Wed, 06 Jul 2022 19:14:00 +0000
Message-ID: <180380.patch.9674356b09aa@nixpkgs.nixlore.dev>
In-Reply-To: <180380@nixpkgs.nixlore.dev>
References: <180380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180380/commits/9674356b09aa50d5a92f79e3bde0ba08b87d4b36
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index a79f0cd77426..46f71c856221 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.1";
+  version = "16.2";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-9qKGaISEHtfKLmTGWLgOz4vfq7BqvDr17AdjCqPDu+Q=";
+    sha256 = "sha256-VQISfScZ11DYiZhQVc8EvXYEAN2/580peP34bBTuXPo=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
