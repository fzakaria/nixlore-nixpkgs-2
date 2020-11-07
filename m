From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Dockapps: new structure
Date: Sat, 07 Nov 2020 02:51:31 +0000
Message-ID: <103050.patch.ce009bb0e260@nixpkgs.nixlore.dev>
In-Reply-To: <103050@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050/commits/ce009bb0e26008a4272d06b7c35eeb1b6a2ff134
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/windowmaker/dockapps/default.nix          | 4 ++++
 pkgs/top-level/all-packages.nix                               | 1 +
 2 files changed, 5 insertions(+)
 create mode 100644 pkgs/applications/window-managers/windowmaker/dockapps/default.nix

diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/default.nix b/pkgs/applications/window-managers/windowmaker/dockapps/default.nix
new file mode 100644
index 000000000000..ffa2b92cb6f6
--- /dev/null
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/default.nix
@@ -0,0 +1,4 @@
+{ config, lib, pkgs }:
+
+lib.makeScope pkgs.newScope (self: with self; {
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db3cc203d8fa..bbd62d5355cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24322,6 +24322,7 @@ in
   windowlab = callPackage ../applications/window-managers/windowlab { };
 
   windowmaker = callPackage ../applications/window-managers/windowmaker { };
+  dockapps = callPackage ../applications/window-managers/windowmaker/dockapps { };
 
   wily = callPackage ../applications/editors/wily { };
 
