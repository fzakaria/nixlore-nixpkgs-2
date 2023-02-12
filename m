From: "James Kay" <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ouroboros: code review fixups
Date: Sun, 12 Feb 2023 19:28:14 +0000
Message-ID: <216044.patch.2a19ad998911@nixpkgs.nixlore.dev>
In-Reply-To: <216044@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044/commits/2a19ad99891178a0352fe4ea009925001a125eb5
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @JulienMalka.

Co-authored-by: Julien Malka <julien@malka.sh>
---
 pkgs/applications/networking/ouroboros/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
index bcd111885188..ebd11dd5ae90 100644
--- a/pkgs/applications/networking/ouroboros/default.nix
+++ b/pkgs/applications/networking/ouroboros/default.nix
@@ -1,6 +1,5 @@
 { stdenv
 , lib
-
 , cmake
 , dnsutils
 , fetchgit
@@ -32,7 +31,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
   meta = {
     description = "A future network prototype descended from RINA";
-    homepage = https://ouroboros.rocks/;
+    homepage = "https://ouroboros.rocks/";
     license = with lib.licenses; [
       lgpl21 # library
       gpl2 # daemons
