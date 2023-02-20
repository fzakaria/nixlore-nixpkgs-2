From: "Adrian Filip" <realadrianfilip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove trailing whitespace
Date: Mon, 20 Feb 2023 21:00:13 +0000
Message-ID: <217360.patch.0b1fce3d735a@nixpkgs.nixlore.dev>
In-Reply-To: <217360@nixpkgs.nixlore.dev>
References: <217360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217360/commits/0b1fce3d735a47ab9b10d56d6a0bed9b30aef0b7
X-GitHub-Login: adrianfilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/giter8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/giter8/default.nix b/pkgs/development/tools/giter8/default.nix
index 9ad9b6cd28d5..af0dbebfa5e0 100644
--- a/pkgs/development/tools/giter8/default.nix
+++ b/pkgs/development/tools/giter8/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, curl, cacert }:
 
-let 
+let
   version="0.16.1";
 in stdenv.mkDerivation {
   name = "giter8";
