From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gephgui-wry: 5.9.1 -> 5.9.4
Date: Sun, 13 Dec 2026 14:23:50 +0000
Message-ID: <601873.patch.bcde028401a2@nixpkgs.nixlore.dev>
In-Reply-To: <601873@nixpkgs.nixlore.dev>
References: <601873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601873/commits/bcde028401a2286574611b11c401ebc773d7f012
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gephgui-wry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
index d7083c596017..32e419ff7c68 100644
--- a/pkgs/by-name/ge/gephgui-wry/package.nix
+++ b/pkgs/by-name/ge/gephgui-wry/package.nix
@@ -15,13 +15,13 @@
   wrapGAppsHook4,
 }:
 let
-  version = "5.9.1";
+  version = "5.9.4";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "gephgui-pkg";
     tag = "v${version}";
-    hash = "sha256-GP9kLtC3OrwHIfNena/wLDeWLkLGIOtvE5UpNUiSoco=";
+    hash = "sha256-9V4w1J8RJ9rNSvSGnjbUY1FBJEFgsC+wgKmhtzaDI3I=";
     fetchSubmodules = true;
   };
 in
