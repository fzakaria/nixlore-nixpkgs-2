From: "Linus Arver" <linusarver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update pkgs/data/fonts/kreative-square-fonts/default.nix
Date: Sat, 30 Jan 2021 01:56:39 +0000
Message-ID: <111238.patch.ca6ad409ded9@nixpkgs.nixlore.dev>
In-Reply-To: <111238@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238/commits/ca6ad409ded91f23a5573d7bdfdd84f664f914f1
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address comments.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/kreative-square-fonts/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
index a023c801eb41..5bbc88856ccf 100644
--- a/pkgs/data/fonts/kreative-square-fonts/default.nix
+++ b/pkgs/data/fonts/kreative-square-fonts/default.nix
@@ -1,11 +1,9 @@
 { lib, fetchFromGitHub }:
 
-let
+fetchFromGitHub {
   pname = "kreative-square-fonts";
   # Upstream does not provide a version.
   version = "unstable-2021-01-29";
-in fetchFromGitHub {
-  name = "${pname}-${version}";
 
   owner = "kreativekorp";
   repo = "open-relay";
