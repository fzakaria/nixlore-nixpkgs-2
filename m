From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Address PR comments (4)
Date: Sun, 16 Jan 2022 22:22:24 +0000
Message-ID: <155269.patch.29923daaba6d@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/29923daaba6dcd1a863e683d3068bd1ce163510c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/socketio-client/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
index 3bd6de160a6b..383602d5a979 100644
--- a/pkgs/development/python-modules/socketio-client/default.nix
+++ b/pkgs/development/python-modules/socketio-client/default.nix
@@ -25,10 +25,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  checkInputs = [
-    coverage
-    nose
-  ];
 
   # Perform networking tests.
   doCheck = false;
