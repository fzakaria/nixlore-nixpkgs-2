From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/sipexer/default.nix
Date: Fri, 05 Aug 2022 17:00:07 +0000
Message-ID: <185278.patch.1b95fca0bb16@nixpkgs.nixlore.dev>
In-Reply-To: <185278@nixpkgs.nixlore.dev>
References: <185278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185278/commits/1b95fca0bb162fd665f5aeb813aa56718098ff03
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 pkgs/tools/networking/sipexer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/sipexer/default.nix b/pkgs/tools/networking/sipexer/default.nix
index 64ad25ea7dfe..b8646270f8ac 100644
--- a/pkgs/tools/networking/sipexer/default.nix
+++ b/pkgs/tools/networking/sipexer/default.nix
@@ -1,6 +1,6 @@
-{ buildGoModule
+{ lib
+, buildGoModule
 , fetchFromGitHub
-, lib
 }:
 
 buildGoModule rec {
