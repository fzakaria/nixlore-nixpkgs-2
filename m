From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] tor: 0.4.4.6 -> 0.4.4.7
Date: Fri, 19 Feb 2021 14:09:43 +0000
Message-ID: <113686.patch.7f7ce6e3d2b2@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/7f7ce6e3d2b22d5453a0ab0d7f43e9e1383333a8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56f764720f9e78ec13fac62a31d6917d50148df2)
---
 pkgs/tools/security/tor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index 04bf598d132a..c3ef85f20872 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tor";
-  version = "0.4.4.6";
+  version = "0.4.4.7";
 
   src = fetchurl {
     url = "https://dist.torproject.org/${pname}-${version}.tar.gz";
-    sha256 = "1p0zpqmbskygx0wmiijhprg8r45n2wqbbjl7kv4gbb83b0alq5az";
+    sha256 = "1vh5kdx7s74il8a6gr7jydbpv0an01nla4y2r8w7h33z2wk2jv9j";
   };
 
   outputs = [ "out" "geoip" ];
