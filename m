From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/development/libraries/concord/default.nix
Date: Wed, 29 Mar 2023 09:18:52 +0000
Message-ID: <223718.patch.33c5f66b17ba@nixpkgs.nixlore.dev>
In-Reply-To: <223718@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718/commits/33c5f66b17ba8d3d12a7900c2f24215530ca3e41
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/concord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
index 5cf8f19d9af1..2e35f7fac400 100644
--- a/pkgs/development/libraries/concord/default.nix
+++ b/pkgs/development/libraries/concord/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkgs }:
+{ lib, stdenv, fetchFromGitHub, cmake, curl }:
 
 stdenv.mkDerivation rec {
   pname = "concord";
