From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf.buildsystem: 1.8 -> 1.9
Date: Wed, 10 Jun 2020 18:26:43 +0000
Message-ID: <90080.patch.0bc5e9d4eb0d@nixpkgs.nixlore.dev>
In-Reply-To: <90080@nixpkgs.nixlore.dev>
References: <90080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90080/commits/0bc5e9d4eb0d35fb474bb0f6e2dceebcb8f7adff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/netsurf/buildsystem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/netsurf/buildsystem/default.nix b/pkgs/applications/misc/netsurf/buildsystem/default.nix
index 9d690546102a..be31ae323d3b 100644
--- a/pkgs/applications/misc/netsurf/buildsystem/default.nix
+++ b/pkgs/applications/misc/netsurf/buildsystem/default.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation rec {
 
   pname = "netsurf-buildsystem";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchurl {
     url = "http://download.netsurf-browser.org/libs/releases/buildsystem-${version}.tar.gz";
-    sha256 = "0ffdjwskxlnh8sk40qqfgksbb1nrdzfxsshrscra0p4nqpkj98z6";
+    sha256 = "0alsmaig9ln8dgllb3z63gq90fiz75jz0ic71fi0k0k898qix14k";
   };
 
   makeFlags = [
