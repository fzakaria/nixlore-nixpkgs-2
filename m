From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: 3.57 -> 3.58
Date: Thu, 22 Oct 2020 09:27:10 +0000
Message-ID: <101342.patch.5e7849e1ef5d@nixpkgs.nixlore.dev>
In-Reply-To: <101342@nixpkgs.nixlore.dev>
References: <101342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101342/commits/5e7849e1ef5dd6fd521c8272259ab47643ae62c9
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/saalen/highlight/-/releases/v3.58
---
 pkgs/tools/text/highlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index a918770aa7b9..65ce6377c4f7 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -5,13 +5,13 @@ with stdenv.lib;
 let
   self = stdenv.mkDerivation rec {
     pname = "highlight";
-    version = "3.57";
+    version = "3.58";
 
     src = fetchFromGitLab {
       owner = "saalen";
       repo = "highlight";
       rev = "v${version}";
-      sha256 = "1xrk7c7akjiwh3wh9bll0qh4g0kqvbzjz9ancpadnk0k7bqi0kxf";
+      sha256 = "1hzfb5varklan41vg9ghfzmzx80s0fg2kr5c9wr0k019s6nvr0zg";
     };
 
     enableParallelBuilding = true;
