From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/packetdrill/default.nix
Date: Wed, 13 Oct 2021 21:32:00 +0000
Message-ID: <141574.patch.8aad1a4e8d74@nixpkgs.nixlore.dev>
In-Reply-To: <141574@nixpkgs.nixlore.dev>
References: <141574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141574/commits/8aad1a4e8d7452b16f29a442c8ebc76a42779542
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/tools/networking/packetdrill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
index d6b74f4379b8..b06e4558fbbf 100644
--- a/pkgs/tools/networking/packetdrill/default.nix
+++ b/pkgs/tools/networking/packetdrill/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0djkwb6l2959f44d98vwb092rghf0qmii8391vrpxqb99j6pv4h6";
   };
   patches = [
-    # Upstream fix for -fno-common tollchains
+    # Upstream fix for -fno-common toolchains
     (fetchpatch {
       name = "fno-common.patch";
       url = "https://github.com/google/packetdrill/commit/c08292838de81a71ee477d5bf9d95b1130a1292b.patch";
