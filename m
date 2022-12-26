From: "Stephane Schitter" <stephane@frozenkiwi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.carddav: 4.4.4 -> 4.4.6
Date: Mon, 26 Dec 2022 19:56:15 +0000
Message-ID: <207868.patch.cb752b3fd662@nixpkgs.nixlore.dev>
In-Reply-To: <207868@nixpkgs.nixlore.dev>
References: <207868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207868/commits/cb752b3fd662c863aebeeeb3d0a33a3cfd1cf5c3
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mstilkerich/rcmcarddav/releases/tag/v4.4.6
---
 pkgs/servers/roundcube/plugins/carddav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roundcube/plugins/carddav/default.nix b/pkgs/servers/roundcube/plugins/carddav/default.nix
index 630cfb23d534..a38739840967 100644
--- a/pkgs/servers/roundcube/plugins/carddav/default.nix
+++ b/pkgs/servers/roundcube/plugins/carddav/default.nix
@@ -2,10 +2,10 @@
 
 roundcubePlugin rec {
   pname = "carddav";
-  version = "4.4.4";
+  version = "4.4.6";
 
   src = fetchzip {
     url = "https://github.com/mstilkerich/rcmcarddav/releases/download/v${version}/carddav-v${version}.tar.gz";
-    sha256 = "1l35z2k43q8cflhzmk43kifrskhcvygrsvbbzs2s8hhjhsz2b3aq";
+    sha256 = "10s4idf5kmkap47fn3i4jkr3mbipibdjcqds8p6p906nr45ngs57";
   };
 }
