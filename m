From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] colima: remove unused runCommand input
Date: Wed, 29 Jun 2022 06:23:18 +0000
Message-ID: <179522.patch.0d80b6c7592f@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/0d80b6c7592f456f4b6e5858a8ac70171a8e33b0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
---
 pkgs/applications/virtualization/colima/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index c423a0c5a30c..e4815e63ed6d 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -7,7 +7,6 @@
 , qemu
 , testers
 , colima
-, runCommand
 }:
 
 buildGoModule rec {
