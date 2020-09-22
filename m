From: "Thibault Gagnaux" <thibault@gagnaux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixes trailing whitespace
Date: Tue, 22 Sep 2020 18:30:30 +0000
Message-ID: <98486.patch.2dd8b9715ca6@nixpkgs.nixlore.dev>
In-Reply-To: <98486@nixpkgs.nixlore.dev>
References: <98486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98486/commits/2dd8b9715ca6897442133be81227a5527185eb27
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index d7232e58ceb0..04fe19377f8e 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -67,10 +67,9 @@ buildPythonPackage rec {
     "TestInstallServerExtension"
     "launch_socket"
     "sock_server"
-  ]
-  ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optional stdenv.isDarwin [
     "test_delete"
-    "test_checkpoints_follow_file" 
+    "test_checkpoints_follow_file"
   ];
 
   # Some of the tests use localhost networking.
