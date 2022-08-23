From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/development/tools/mdfmt/default.nix
Date: Tue, 23 Aug 2022 15:35:33 +0000
Message-ID: <188040.patch.896ff25c3cb5@nixpkgs.nixlore.dev>
In-Reply-To: <188040@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040/commits/896ff25c3cb56947f467486d0be65cc03128fe84
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/tools/mdfmt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
index 1a145c8d9f08..fe33701f07e6 100644
--- a/pkgs/development/tools/mdfmt/default.nix
+++ b/pkgs/development/tools/mdfmt/default.nix
@@ -1,8 +1,8 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
+{ lib
+, buildGoModule
+, fetchFromGitHub
 }:
+
 buildGoModule rec {
   pname = "mdfmt";
   version = "unstable-20181128";
