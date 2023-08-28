From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] qt5.qtscript: fix version
Date: Mon, 28 Aug 2023 19:04:03 +0000
Message-ID: <252028.patch.8735f248ea95@nixpkgs.nixlore.dev>
In-Reply-To: <252028@nixpkgs.nixlore.dev>
References: <252028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252028/commits/8735f248ea9561cc6e8c3b0121a48003c9edaa03
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No upstream changes so the version number stayed at 5.15.9 I guess?

(cherry picked from commit 13bd5d4dbd23db80eb16c7af2dab362a92f42fbe)
---
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index d889891519d14..c7bda8a8e8daa 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -2,7 +2,9 @@
 
 let
   version = "5.15.10";
-  overrides = {};
+  overrides = {
+    qtscript.version = "5.15.9";
+  };
 
   mk = name: args:
     let
