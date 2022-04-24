From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jicofo: 1.0-832 -> 1.0-874
Date: Sun, 24 Apr 2022 06:05:53 +0000
Message-ID: <170058.patch.411e0eee774b@nixpkgs.nixlore.dev>
In-Reply-To: <170058@nixpkgs.nixlore.dev>
References: <170058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170058/commits/411e0eee774b5bd232a081c47c8253d6fd0aa40f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jicofo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 71a087afcd93..8092ed539bbd 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jicofo";
-  version = "1.0-832";
+  version = "1.0-874";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "ZSzxD4RCsIkNtB4agBRZkzbJOi6ttzlc4Qw5n0t5syc=";
+    sha256 = "Xwx16zq0Nx5AM1jmXcWQoCtoLNSurFDlp0TlLcka3Zk=";
   };
 in
 stdenv.mkDerivation {
