From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: remove unused assertion
Date: Mon, 24 Oct 2022 00:07:39 +0000
Message-ID: <197460.patch.677f5e15f40d@nixpkgs.nixlore.dev>
In-Reply-To: <197460@nixpkgs.nixlore.dev>
References: <197460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197460/commits/677f5e15f40d872f5465c474a1ff61d058a49c20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/chrony/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/chrony/default.nix b/pkgs/tools/networking/chrony/default.nix
index 585117b5cc73..de710e6b3f18 100644
--- a/pkgs/tools/networking/chrony/default.nix
+++ b/pkgs/tools/networking/chrony/default.nix
@@ -1,8 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, libcap, readline, texinfo, nss, nspr
 , libseccomp, pps-tools, gnutls }:
 
-assert stdenv.isLinux -> libcap != null;
-
 stdenv.mkDerivation rec {
   pname = "chrony";
   version = "4.3";
