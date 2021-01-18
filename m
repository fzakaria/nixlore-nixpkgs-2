From: =?utf-8?q?Lars_M=C3=BChmel?= <larsmuehmel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune.plugins.kak-auto-pairs: fix lib
Date: Mon, 18 Jan 2021 18:01:50 +0000
Message-ID: <109807.patch.f4d0aad70898@nixpkgs.nixlore.dev>
In-Reply-To: <109807@nixpkgs.nixlore.dev>
References: <109807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109807/commits/f4d0aad70898c33866efd78cae5be44761d814d8
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/plugins/kak-auto-pairs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/kak-auto-pairs.nix b/pkgs/applications/editors/kakoune/plugins/kak-auto-pairs.nix
index c81244ba1333..36842f999a56 100644
--- a/pkgs/applications/editors/kakoune/plugins/kak-auto-pairs.nix
+++ b/pkgs/applications/editors/kakoune/plugins/kak-auto-pairs.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub }:
 stdenv.mkDerivation {
   name = "kak-auto-pairs";
   version = "2020-07-14";
