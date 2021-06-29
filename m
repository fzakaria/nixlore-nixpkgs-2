From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] volk: remove unused argument
Date: Tue, 29 Jun 2021 11:20:12 +0000
Message-ID: <128616.patch.89aa7809ed16@nixpkgs.nixlore.dev>
In-Reply-To: <128616@nixpkgs.nixlore.dev>
References: <128616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128616/commits/89aa7809ed166c308659efbb100a18564cbadcca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8c0b77793f90283b9e652504de63f8086d98c14)
---
 pkgs/development/libraries/volk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
index 34f7a7d8a8e1..3a26344d1552 100644
--- a/pkgs/development/libraries/volk/default.nix
+++ b/pkgs/development/libraries/volk/default.nix
@@ -2,7 +2,6 @@
 , lib
 , fetchFromGitHub
 , cmake
-, cppunit
 , python3
 , enableModTool ? true
 , removeReferencesTo
