From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/data/fonts/kreative-square-fonts/default.nix
Date: Sat, 30 Jan 2021 01:56:42 +0000
Message-ID: <111238.patch.c7e81bf08b77@nixpkgs.nixlore.dev>
In-Reply-To: <111238@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238/commits/c7e81bf08b77ac9ac15202d8630e3dfb25b0056a
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/kreative-square-fonts/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
index 449b23f04d49..49cb7bd80acb 100644
--- a/pkgs/data/fonts/kreative-square-fonts/default.nix
+++ b/pkgs/data/fonts/kreative-square-fonts/default.nix
@@ -1,7 +1,10 @@
 { lib, fetchFromGitHub }:
 
-fetchFromGitHub {
+let
   pname = "kreative-square-fonts";
+  version = "unstable-2021-01-29";
+fetchFromGitHub {
+  name = "${pname}-${version}";
 
   owner = "kreativekorp";
   repo = "open-relay";
