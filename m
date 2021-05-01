From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2018.2.44329 -> 2021.1.13597
Date: Sat, 01 May 2021 08:01:21 +0000
Message-ID: <121368.patch.945f29ca0e72@nixpkgs.nixlore.dev>
In-Reply-To: <121368@nixpkgs.nixlore.dev>
References: <121368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121368/commits/945f29ca0e72ef83a4d51f04d3a5fd4e4599eeff
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a very long list of CVE...
---
 pkgs/servers/jetbrains/youtrack.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
index c3680d76b96e..5258a0224be8 100644
--- a/pkgs/servers/jetbrains/youtrack.nix
+++ b/pkgs/servers/jetbrains/youtrack.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "youtrack";
-  version = "2018.2.44329";
+  version = "2021.1.13597";
 
   jar = fetchurl {
     url = "https://download.jetbrains.com/charisma/${pname}-${version}.jar";
-    sha256 = "1fnnpyikr1x443vxy6f7vlv550sbahpps8awyn13jpg7kpgfm7lk";
+    sha256 = "0lc0ra95ix5bs1spfjnx5akh8jm754v8lc3yja8dc438zi221qhh";
   };
 
   nativeBuildInputs = [ makeWrapper ];
