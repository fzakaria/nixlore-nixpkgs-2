From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libtheora/default.nix
Date: Wed, 31 Mar 2021 10:48:27 +0000
Message-ID: <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
In-Reply-To: <118132@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132/commits/ce52305bd858537d17ee4e030f8feedb5e0b37f2
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtheora/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
index 2704f0362481..8f0c4d818f4c 100644
--- a/pkgs/development/libraries/libtheora/default.nix
+++ b/pkgs/development/libraries/libtheora/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation rec {
     url = "http://downloads.xiph.org/releases/theora/${name}.tar.gz";
     sha256 = "0swiaj8987n995rc7hw0asvpwhhzpjiws8kr3s6r44bqqib2k5a0";
   };
+
   patches = [
     # fix error in autoconf scripts
     (fetchpatch {
