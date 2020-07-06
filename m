From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/39] sad: mark package as broken because if depends on dropped ghc-8.4.4
Date: Mon, 06 Jul 2020 14:34:38 +0000
Message-ID: <92461.patch.b4dd96b2062a@nixpkgs.nixlore.dev>
In-Reply-To: <92461@nixpkgs.nixlore.dev>
References: <92461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92461/commits/b4dd96b2062aedf16d738b7e39c453ce9cf35574
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @schmitthenner.
---
 pkgs/applications/science/logic/sad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/sad/default.nix b/pkgs/applications/science/logic/sad/default.nix
index f1066abf6931..77613a135710 100644
--- a/pkgs/applications/science/logic/sad/default.nix
+++ b/pkgs/applications/science/logic/sad/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation {
     maintainers = [ stdenv.lib.maintainers.schmitthenner ];
     homepage = "http://nevidal.org/sad.en.html";
     platforms = stdenv.lib.platforms.linux;
+    broken = true;  # ghc-8.4.4 is gone from Nixpkgs
   };
 }
