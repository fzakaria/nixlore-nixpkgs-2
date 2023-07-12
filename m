From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdist: 1.7.3 -> 1.7.4
Date: Wed, 12 Jul 2023 11:42:49 +0000
Message-ID: <243058.patch.beaaa170aba2@nixpkgs.nixlore.dev>
In-Reply-To: <243058@nixpkgs.nixlore.dev>
References: <243058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243058/commits/beaaa170aba2080358d2f79ebb3213a348800819
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dnsdist.org/changelog.html#change-1.7.4
---
 pkgs/servers/dns/dnsdist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/dnsdist/default.nix b/pkgs/servers/dns/dnsdist/default.nix
index 3878b554afd2..1436caad5b71 100644
--- a/pkgs/servers/dns/dnsdist/default.nix
+++ b/pkgs/servers/dns/dnsdist/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dnsdist";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/dnsdist-${version}.tar.bz2";
-    hash = "sha256-fq9vrC8mVlxdhljUKiE3meBfTTvGjnxxbnF030ExWIY=";
+    hash = "sha256-RxaL6Nq9+NNeUM9hAZKjkUWLkZU0VcaMpey3fYBoqV0=";
   };
 
   patches = [
