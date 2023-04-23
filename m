From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: 2.0.12 -> 2.13
Date: Sun, 23 Apr 2023 15:50:39 +0000
Message-ID: <227828.patch.e4497988b467@nixpkgs.nixlore.dev>
In-Reply-To: <227828@nixpkgs.nixlore.dev>
References: <227828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227828/commits/e4497988b467b44821ce3068557663ad224896b7
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change in versioning scheme from `<epoch>.<major>.<minor>` to
`<major>.<minor>.<patch>`. Also

- Babel: IPv4 via IPv6 extension (RFC 9229)
- Babel: Improve authentication on lossy networks
- BGP: New 'allow bgp_med' option
- BSD: Support for IPv4 routes with IPv6 nexthop on FreeBSD
- Experimental BMP protocol implementation
- Important bugfixes

Source and release notes:
<https://bird.network.cz/pipermail/bird-users/2023-April/016863.html>
---
 pkgs/servers/bird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index 467e3ffe70b9..a918c5c00262 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.0.12";
+  version = "2.13";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-PsRiojfQbR9EVdbsAKQvCxaGBh/JiOXImoQdAd11O1M=";
+    hash = "sha256-jYlePjEYgOnvuIi0OGy+wvfhi/uDNOjUyMp8Q0EJJjg=";
   };
 
   nativeBuildInputs = [ flex bison ];
