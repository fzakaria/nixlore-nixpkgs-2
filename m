From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cinnamon.cinnamon-common: add patch for new cjs
Date: Mon, 28 Sep 2020 13:14:07 +0000
Message-ID: <99008.patch.1e80ede78db7@nixpkgs.nixlore.dev>
In-Reply-To: <99008@nixpkgs.nixlore.dev>
References: <99008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99008/commits/1e80ede78db728b1f5caa2089532bb20138639ec
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 35ca865bc1b9..496f0bb3d3f6 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/linuxmint/cinnamon/commit/ce99760fa15c3de2e095b9a5372eeaca646fbed1.patch";
       sha256 = "0p2sbdi5w7sgblqbgisb6f8lcj1syzq5vlk0ilvwaqayxjylg8gz";
     })
+    (fetchpatch {
+      url = "https://leigh123linux.fedorapeople.org/pub/patches/new_cjs.patch";
+      sha256 = "07biv3vkbn3jzijbdrxcw73p8xz2djbsax014mlkvmryrmys0rg4";
+    })
   ];
 
   buildInputs = [
