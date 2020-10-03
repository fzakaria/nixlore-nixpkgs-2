From: =?utf-8?q?Sol=C3=A8ne_Rapenne?= <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.34.2 -> 1.35.0
Date: Sat, 03 Oct 2020 16:45:53 +0000
Message-ID: <99490.patch.807bb3901288@nixpkgs.nixlore.dev>
In-Reply-To: <99490@nixpkgs.nixlore.dev>
References: <99490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99490/commits/807bb3901288c065e806fd91ef8dc60c7540b36d
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/mediawiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/mediawiki/default.nix b/pkgs/servers/web-apps/mediawiki/default.nix
index b9e0acfedb8f..78f01f19faaf 100644
--- a/pkgs/servers/web-apps/mediawiki/default.nix
+++ b/pkgs/servers/web-apps/mediawiki/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.34.2";
+  version = "1.35.0";
 
   src = with stdenv.lib; fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${versions.majorMinor version}/${pname}-${version}.tar.gz";
-    sha256 = "1mi46a14b2080x6mh61mb49xq0ky27g0lbm3gqgvkgckc1zmbp0f";
+    sha256 = "1m1f7yaabmfpp3ma394j9nqhx9xv47vpbc48qrbknlq3xhfvqzrs";
   };
 
   prePatch = ''
