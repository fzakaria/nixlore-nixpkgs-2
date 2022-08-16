From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devito: unstable-2022-04-22 -> 4.7.1
Date: Tue, 16 Aug 2022 12:29:27 +0000
Message-ID: <186951.patch.8a015d2c0ebd@nixpkgs.nixlore.dev>
In-Reply-To: <186951@nixpkgs.nixlore.dev>
References: <186951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186951/commits/8a015d2c0ebd02463bd92ddf27a7bf0feed0d6ff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97552f0fbcb0e8d4a0b19612bcf9a7e6b2f3cf95)
---
 pkgs/development/python-modules/devito/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index 33a8ed240b85..2aa669e44a33 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -22,13 +22,13 @@
 
 buildPythonPackage rec {
   pname = "devito";
-  version = "unstable-2022-04-22";
+  version = "4.7.1";
 
   src = fetchFromGitHub {
     owner = "devitocodes";
     repo = "devito";
-    rev = "7cb52eded4038c1a0ee92cfd04d3412c48f2fb7c";
-    sha256 = "sha256-75hkkufQK9Nv65DBz8cmYTfkxH/UUWDQK/rGUDULvjM=";
+    rev = "v${version}";
+    sha256 = "sha256-crKTxlueE8NGjAqu625iFvp35UK2U7+9kl8rpbzf0gs=";
   };
 
   postPatch = ''
