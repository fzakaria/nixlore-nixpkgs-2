From: "mar-jac" <55053226+mar-jac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tmpreaper: Add support for tmpreaper v 1.6.17
Date: Fri, 10 Mar 2023 22:06:07 +0000
Message-ID: <220565.patch.2024facf1eae@nixpkgs.nixlore.dev>
In-Reply-To: <220565@nixpkgs.nixlore.dev>
References: <220565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220565/commits/2024facf1eaef1a9265804beea58dd6b6c2f573e
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added lib attribute.
---
 pkgs/tools/misc/tmpreaper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index e0a2f88315b0..8a0fa8374f5b 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoconf, automake }:
+{ stdenv, lib, fetchurl, autoconf, automake }:
 
 let
   inherit (stdenv.lib) optional;
