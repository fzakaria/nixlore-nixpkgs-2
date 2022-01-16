From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Apply suggestions from code review
Date: Sun, 16 Jan 2022 22:22:26 +0000
Message-ID: <155269.patch.fea4aa8a268b@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/fea4aa8a268b25212dbf575eb2bcfeab467ab441
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socketio-client/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
index 1a770fc36581..2842e3751732 100644
--- a/pkgs/development/python-modules/socketio-client/default.nix
+++ b/pkgs/development/python-modules/socketio-client/default.nix
@@ -3,8 +3,6 @@
 , requests
 , six
 , websocket-client
-, coverage
-, nose
 , fetchFromGitHub
 }:
 
@@ -25,7 +23,6 @@ buildPythonPackage rec {
     requests
   ];
 
-
   # Perform networking tests.
   doCheck = false;
 
