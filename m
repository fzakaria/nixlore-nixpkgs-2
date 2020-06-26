From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezquake: 3.2 -> 3.2.1
Date: Fri, 26 Jun 2020 08:29:18 +0000
Message-ID: <91568.patch.4ad10ebc6809@nixpkgs.nixlore.dev>
In-Reply-To: <91568@nixpkgs.nixlore.dev>
References: <91568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91568/commits/4ad10ebc680949e21c8914027bc420273dad201d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ezquake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
index 83dadb7192cb..53f015c24d90 100644
--- a/pkgs/games/ezquake/default.nix
+++ b/pkgs/games/ezquake/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ezquake";
-  version = "3.2";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "ezQuake";
     repo = pname + "-source";
     rev = version;
-    sha256 = "11kyrqpc8w393kvfz2p2h2m7k8rm4w644m86w733b8w157f2fsk0";
+    sha256 = "0qs3a9mlcgk5gry48aifw9gszi4vhsrrjwk1f51vfnvfb5jkirqa";
   };
 
   nativeBuildInputs = [ pkgconfig ];
