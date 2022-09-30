From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] squid: 5.6 -> 5.7
Date: Fri, 30 Sep 2022 17:02:56 +0000
Message-ID: <193743.patch.f455a0fc3c8e@nixpkgs.nixlore.dev>
In-Reply-To: <193743@nixpkgs.nixlore.dev>
References: <193743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193743/commits/f455a0fc3c8ef7bed9c00d935676105773214c47
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.squid-cache.org/Versions/v5/squid-5.7-RELEASENOTES.html
https://www.openwall.com/lists/oss-security/2022/09/23/1
https://www.openwall.com/lists/oss-security/2022/09/23/2

Fixes: CVE-2022-41317, CVE-2022-41318
---
 pkgs/servers/squid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 23749170386c..19bfa152c023 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "squid";
-  version = "5.6";
+  version = "5.7";
 
   src = fetchurl {
     url = "http://www.squid-cache.org/Versions/v5/${pname}-${version}.tar.xz";
-    sha256 = "sha256-ONJzOKNHWXzg6T0MO+bl9mtnUEF8R0yofuDWG7bRSNs=";
+    hash = "sha256-awdTqrpMnE79Mz5nEkyuz3rWzC04WB8Z0vAyH1t+zYE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
