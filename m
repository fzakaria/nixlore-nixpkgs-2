From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wslink: 2.6.0 -> 2.7.0
Date: Sun, 13 Dec 2026 11:07:12 +0000
Message-ID: <601801.patch.9ec5ae6b8846@nixpkgs.nixlore.dev>
In-Reply-To: <601801@nixpkgs.nixlore.dev>
References: <601801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601801/commits/9ec5ae6b88464b4abef1ccc1802518f284ec4362
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wslink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
index 5b9b64065d85..3347a9cd7e39 100644
--- a/pkgs/development/python-modules/wslink/default.nix
+++ b/pkgs/development/python-modules/wslink/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wslink";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitware";
     repo = "wslink";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MKBnMnG8DwEaxc2KXmvZVNjYnT0JkLr1brYJLBvik4=";
+    hash = "sha256-44bE+jLWB7T1dS27DwrocTRjbHzaqHKnR4YWq7u6voI=";
   };
 
   build-system = [ hatchling ];
