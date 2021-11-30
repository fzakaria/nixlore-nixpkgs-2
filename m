From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/science/biology/repseek/default.nix
Date: Tue, 30 Nov 2021 14:01:52 +0000
Message-ID: <148017.patch.64db73c8bde2@nixpkgs.nixlore.dev>
In-Reply-To: <148017@nixpkgs.nixlore.dev>
References: <148017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148017/commits/64db73c8bde2eaba0e1a2ea76fd3271a886df329
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/biology/repseek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/repseek/default.nix b/pkgs/applications/science/biology/repseek/default.nix
index fca4cc8bff6d..4588a8eb9742 100644
--- a/pkgs/applications/science/biology/repseek/default.nix
+++ b/pkgs/applications/science/biology/repseek/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "repseek-${version}";
+  pname = "repseek";
   version = "9Sep2014";
   src = fetchurl {
     url = "https://bioinfo.mnhn.fr/abi/public/RepSeek/RepSeek.${version}.tgz";
