From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bgpq3: remove obsolete preInstall hook
Date: Thu, 10 Feb 2022 22:08:51 +0000
Message-ID: <159060.patch.7ab39f82db14@nixpkgs.nixlore.dev>
In-Reply-To: <159060@nixpkgs.nixlore.dev>
References: <159060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159060/commits/7ab39f82db1424fc28abf49ad3276dbd405bad11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bgpq3/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/bgpq3/default.nix b/pkgs/tools/networking/bgpq3/default.nix
index 3bdb4fb4d91a..1fe2f83f8a18 100644
--- a/pkgs/tools/networking/bgpq3/default.nix
+++ b/pkgs/tools/networking/bgpq3/default.nix
@@ -8,12 +8,9 @@ stdenv.mkDerivation rec {
     owner = "snar";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-rOpggVlXKaf3KBhfZ2lVooDaQA0iRjSbsLXF02GEyBw=";
+    hash = "sha256-rOpggVlXKaf3KBhfZ2lVooDaQA0iRjSbsLXF02GEyBw=";
   };
 
-  # Fix binary install location. Remove with next upstream release.
-  preInstall = "mkdir -p $out/bin";
-
   meta = with lib; {
     description = "bgp filtering automation tool";
     homepage = "https://github.com/snar/bgpq3";
