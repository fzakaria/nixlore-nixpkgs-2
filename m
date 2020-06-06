From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: 2.8.0 -> 2.8.1
Date: Sat, 06 Jun 2020 20:47:23 +0000
Message-ID: <89696.patch.4244898935c7@nixpkgs.nixlore.dev>
In-Reply-To: <89696@nixpkgs.nixlore.dev>
References: <89696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89696/commits/4244898935c76b58cad30ed6effe1ed0c7697fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/buildbot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
index f9a73d248315..415a871488e4 100644
--- a/pkgs/development/python-modules/buildbot/default.nix
+++ b/pkgs/development/python-modules/buildbot/default.nix
@@ -25,15 +25,15 @@ let
 
   package = buildPythonPackage rec {
     pname = "buildbot";
-    version = "2.8.0";
+    version = "2.8.1";
 
-    # tests fail with the 2.8.0 sdist, so fetchFromGitHub instead
+    # tests fail with the 2.8.1 sdist, so fetchFromGitHub instead
     # https://github.com/buildbot/buildbot/pull/5322
     src = fetchFromGitHub {
       owner = "buildbot";
       repo = "buildbot";
       rev = "v${version}";
-      sha256 = "0akd61mgjp53c3vyf2yyzd0xf0cjwpvsi7g8pz72xrvnil1s4w7k";
+      sha256 = "0y182wmlgcsm7s5sr3imjfxrjs5pkrdsx85gwi68f4iwkv0a7l5f";
     };
     sourceRoot = "./source/master";
 
