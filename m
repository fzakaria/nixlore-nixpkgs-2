From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tremc: set license to GPL 3+
Date: Wed, 14 Oct 2020 07:18:22 +0000
Message-ID: <100479.patch.c3e6fbe81e9c@nixpkgs.nixlore.dev>
In-Reply-To: <100479@nixpkgs.nixlore.dev>
References: <100479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100479/commits/c3e6fbe81e9c5bf3b3cad5a7d4ad6d71914215dd
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tremc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 0cb8b228e26d..485366afe939 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -44,6 +44,6 @@ python3Packages.buildPythonApplication rec {
   meta = with stdenv.lib; {
     description = "Curses interface for transmission";
     homepage = "https://github.com/tremc/tremc";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
   };
 }
