From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/networking/flottbot/default.nix
Date: Tue, 02 May 2023 09:39:59 +0000
Message-ID: <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
In-Reply-To: <229444@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444/commits/1f7b9b5cf3b283a8359ae698437030e375da54fb
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/networking/flottbot/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
index c88586f95f90..bad7216f77fe 100644
--- a/pkgs/applications/networking/flottbot/default.nix
+++ b/pkgs/applications/networking/flottbot/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+, nixosTests
+}:
 buildGoModule rec {
   pname = "flottbot";
   version = "0.12.0";
