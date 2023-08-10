From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: correct hash for 1.26.0
Date: Thu, 10 Aug 2023 07:45:36 +0000
Message-ID: <248309.patch.d3c2bac5d932@nixpkgs.nixlore.dev>
In-Reply-To: <248309@nixpkgs.nixlore.dev>
References: <248309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248309/commits/d3c2bac5d932ca85b53f857203a66104a62fef05
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the short commit hash needs to be updated to match version 1.26.0
---
 pkgs/applications/networking/deck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
index 820098097549..ba5204b66139 100644
--- a/pkgs/applications/networking/deck/default.nix
+++ b/pkgs/applications/networking/deck/default.nix
@@ -1,6 +1,6 @@
 { buildGoModule, lib, installShellFiles, fetchFromGitHub }:
 let
-  short_hash = "86497a5";
+  short_hash = "63b9742";
 in buildGoModule rec {
   pname = "deck";
   version = "1.26.0";
