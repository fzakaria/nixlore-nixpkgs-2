From: "Sasha Bogicevic" <sasa.bogicevic@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 71766 Viber hash mismatch in fixed-output derivation
Date: Thu, 27 Aug 2020 13:07:00 +0000
Message-ID: <96465.patch.012468d89915@nixpkgs.nixlore.dev>
In-Reply-To: <96465@nixpkgs.nixlore.dev>
References: <96465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96465/commits/012468d899154af40830079f36b34b8137bbde04
X-GitHub-Login: v0d1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/viber/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index e53b8c7391e8..2c29d5df75c5 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation {
   pname = "viber";
-  version = "7.0.0.1035";
+  version = "13.5.0.64";
 
   src = fetchurl {
     url = "https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
-    sha256 = "06mp2wvqx4y6rd5gs2mh442qcykjrrvwnkhlpx0lara331i2p0lj";
+    sha256 = "0rs26x0lycavybn6k1hbb5kzms0zzcmxlrmi4g8k7vyafj6s8dqh";
   };
 
   buildInputs = [ dpkg makeWrapper ];
