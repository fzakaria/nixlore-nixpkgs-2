From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eolie: switch back to normal webkitgtk
Date: Sun, 19 Dec 2021 18:42:47 +0000
Message-ID: <151354.patch.1bb3af849a2f@nixpkgs.nixlore.dev>
In-Reply-To: <151354@nixpkgs.nixlore.dev>
References: <151354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151354/commits/1bb3af849a2f0263f49824b3e69c1c0a18d401d4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i i can't reproduce the issue mentioned in #95559
---
 pkgs/applications/networking/browsers/eolie/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/eolie/default.nix b/pkgs/applications/networking/browsers/eolie/default.nix
index f6dc79a2a0f3..9a8156e0cf32 100644
--- a/pkgs/applications/networking/browsers/eolie/default.nix
+++ b/pkgs/applications/networking/browsers/eolie/default.nix
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     gtkspell3
     hunspell
     libsecret
-    (webkitgtk.override {enableGLES = false;})
+    webkitgtk
     glib
   ];
 
