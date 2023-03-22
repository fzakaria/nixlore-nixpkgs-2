From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honk: 0.9.8 -> 0.9.91
Date: Wed, 22 Mar 2023 19:11:56 +0000
Message-ID: <222594.patch.319f623d4178@nixpkgs.nixlore.dev>
In-Reply-To: <222594@nixpkgs.nixlore.dev>
References: <222594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222594/commits/319f623d417867171b5abe7980c2930218a976c6
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://humungus.tedunangst.com/r/honk/v/v0.9.91/f/docs/changelog.txt

For existing installations the database schema must be manually updated
by executing `honk upgrade`.
---
 pkgs/servers/honk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
index 913b607ac843..cdcc0ddb63ac 100644
--- a/pkgs/servers/honk/default.nix
+++ b/pkgs/servers/honk/default.nix
@@ -2,11 +2,11 @@
 
 buildGoModule rec {
   pname = "honk";
-  version = "0.9.8";
+  version = "0.9.91";
 
   src = fetchurl {
     url = "https://humungus.tedunangst.com/r/honk/d/honk-${version}.tgz";
-    sha256 = "0vh8y1aj2w0y2zxmybhik4iv7myyldfzkd75nzgmlz3vycr60rh6";
+    hash = "sha256-+NFWTTMVdngWsC8/EIN2xJC/5C4naaAekk/YoA17wFk=";
   };
   vendorHash = null;
 
