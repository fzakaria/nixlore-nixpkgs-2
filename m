From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokuwiki: 2022-07-31 -> 2022-07-31a
Date: Sun, 18 Sep 2022 07:16:16 +0000
Message-ID: <191751.patch.f078d741f73d@nixpkgs.nixlore.dev>
In-Reply-To: <191751@nixpkgs.nixlore.dev>
References: <191751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191751/commits/f078d741f73df3031d9f2563f6053afda33cb9f4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/dokuwiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/dokuwiki/default.nix b/pkgs/servers/web-apps/dokuwiki/default.nix
index 439576ed8100..e77defae33ab 100644
--- a/pkgs/servers/web-apps/dokuwiki/default.nix
+++ b/pkgs/servers/web-apps/dokuwiki/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dokuwiki";
-  version = "2022-07-31";
+  version = "2022-07-31a";
 
   src = fetchFromGitHub {
     owner = "splitbrain";
     repo = pname;
     rev = "release_stable_${version}";
-    sha256 = "sha256-FreJsajdfoefQHo6rBzkImDUvR3Zb7rBQTYhYvyRJC4=";
+    sha256 = "sha256-gtWEtc3kbMokKycTx71XXblkDF39i926uN2kU3oOeVw=";
   };
 
   preload = writeText "preload.php" ''
