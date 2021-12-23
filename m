From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eolie: switch back to normal webkitgtk
Date: Thu, 23 Dec 2021 21:34:59 +0000
Message-ID: <151914.patch.fba38582959c@nixpkgs.nixlore.dev>
In-Reply-To: <151914@nixpkgs.nixlore.dev>
References: <151914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151914/commits/fba38582959cdfbe39a954e4dbbb13b1d959b489
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i i can't reproduce the issue mentioned in #95559

(cherry picked from commit 1bb3af849a2f0263f49824b3e69c1c0a18d401d4)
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
 
