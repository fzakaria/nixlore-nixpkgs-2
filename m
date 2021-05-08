From: "birlorg" <python@birl.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 20:26:21 +0000
Message-ID: <122237.patch.e6ed1aca78e7@nixpkgs.nixlore.dev>
In-Reply-To: <122237@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237/commits/e6ed1aca78e73315d565656080af2827b5147710
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, I'm editing using the web UI and I forgot to delete this patch as it's no longer needed.
---
 pkgs/tools/networking/spiped/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/networking/spiped/default.nix b/pkgs/tools/networking/spiped/default.nix
index d534f00ad402..315d3b0c2470 100644
--- a/pkgs/tools/networking/spiped/default.nix
+++ b/pkgs/tools/networking/spiped/default.nix
@@ -20,11 +20,6 @@ stdenv.mkDerivation rec {
       --replace "rm" "${coreutils}/bin/rm"   \
       --replace "2>/dev/null" "2>stderr.log"
 
-    substituteInPlace POSIX/posix-cflags.sh  \
-      --replace "rm" "${coreutils}/bin/rm"   \
-      --replace ">/dev/stderr" ">stderr.log" \
-      --replace "2>/dev/null" "2>stderr.log"
-  '';
 
   installPhase = ''
     runHook preInstall
