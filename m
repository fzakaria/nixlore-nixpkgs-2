From: =?utf-8?q?F=C3=A1bio_Mendes?= <fabiomendesilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tiled: 1.8.4 -> 1.9.1
Date: Sun, 28 Aug 2022 19:29:45 +0000
Message-ID: <188687.patch.13d24e801181@nixpkgs.nixlore.dev>
In-Reply-To: <188687@nixpkgs.nixlore.dev>
References: <188687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188687/commits/13d24e8011811cdfbdaf362e4eb57a17ac1ab402
X-GitHub-Login: mendsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put the sha256 results from command:
nix-prefetch-url --unpack https://github.com/mapeditor/tiled/archive/74bee555225cdf98a408966ad657bc5c8cadb8ab.zip

And meeting the contribution rules.
---
 pkgs/applications/editors/tiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 7be6d4897109..b1a8540d1116 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "tiled";
-  version = "1.8.4";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "bjorn";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-QYA2krbwH807BkzVST+/+sjSR6So/aGY/YenEjYxE48=";
+    sha256 = "0k6b5bnlaw9dk8wl0h54c07c6933hmmf5xchkffq00pcwjxbvy7a";
   };
 
   nativeBuildInputs = [ pkg-config qmake ];
