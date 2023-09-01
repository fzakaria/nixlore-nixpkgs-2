From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] latvia-eid-middleware: init at 2.1.1
Date: Fri, 01 Sep 2023 07:40:04 +0000
Message-ID: <252719.patch.b66a3211f5b2@nixpkgs.nixlore.dev>
In-Reply-To: <252719@nixpkgs.nixlore.dev>
References: <252719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252719/commits/b66a3211f5b249dd9a08756777dafc7fc4efb172
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/latvia-eid-middleware/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/latvia-eid-middleware/default.nix b/pkgs/tools/misc/latvia-eid-middleware/default.nix
index 5469d0dcab3d9..fb682dac83ace 100644
--- a/pkgs/tools/misc/latvia-eid-middleware/default.nix
+++ b/pkgs/tools/misc/latvia-eid-middleware/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchurl, pkgs, autoPatchelfHook }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkgs,
+  autoPatchelfHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "latvia-eid-middleware";
