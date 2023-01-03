From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] osm2pgsql: pin fmt_7 -> fmt_8
Date: Tue, 03 Jan 2023 03:02:46 +0000
Message-ID: <208834.patch.9e570e9ceab6@nixpkgs.nixlore.dev>
In-Reply-To: <208834@nixpkgs.nixlore.dev>
References: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834/commits/9e570e9ceab6c78b8e48356f5c2dc0e09f4226d0
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to latest supported fmt.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79db555950cc..b71f7371801b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31308,7 +31308,8 @@ with pkgs;
   oroborus = callPackage ../applications/window-managers/oroborus {};
 
   osm2pgsql = callPackage ../tools/misc/osm2pgsql {
-    fmt = fmt_7;
+    # fmt_9 is not supported: https://github.com/openstreetmap/osm2pgsql/issues/1859
+    fmt = fmt_8;
   };
 
   ostinato = libsForQt5.callPackage ../applications/networking/ostinato { };
