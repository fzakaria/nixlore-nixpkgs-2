From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] joplin: fix build by adding missing deps
Date: Sun, 13 Sep 2020 13:35:45 +0000
Message-ID: <97908.patch.9c12892e7ba1@nixpkgs.nixlore.dev>
In-Reply-To: <97908@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908/commits/9c12892e7ba11c32ea9f4e7a2349c7e7cc5974f9
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #97479
---
 pkgs/development/node-packages/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index ef0b5af59cdf..be1b58acd79e 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -207,6 +207,8 @@ let
         # https://sharp.pixelplumbing.com/install
         vips
 
+        libsecret
+        self.node-gyp-build
         self.node-pre-gyp
       ];
     };
