From: =?utf-8?q?Sol=C3=A8ne_Rapenne?= <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezquake: 3.2 -> 3.2.2
Date: Sat, 03 Oct 2020 16:11:04 +0000
Message-ID: <99487.patch.ccc6c5faaef8@nixpkgs.nixlore.dev>
In-Reply-To: <99487@nixpkgs.nixlore.dev>
References: <99487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99487/commits/ccc6c5faaef865019be7bbd38b42fcc4a0c78465
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ezquake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
index 83dadb7192cb..802125e3f8b1 100644
--- a/pkgs/games/ezquake/default.nix
+++ b/pkgs/games/ezquake/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ezquake";
-  version = "3.2";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "ezQuake";
     repo = pname + "-source";
     rev = version;
-    sha256 = "11kyrqpc8w393kvfz2p2h2m7k8rm4w644m86w733b8w157f2fsk0";
+    sha256 = "1rfp816gnp7jfd27cg1la5n1q6z2wgd9qljnlmnx7v2jixql8brf";
   };
 
   nativeBuildInputs = [ pkgconfig ];
