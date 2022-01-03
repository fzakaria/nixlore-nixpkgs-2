From: "Steamwalker" <steamwalker@xs4all.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 8.2.3848 -> 8.2.3993
Date: Mon, 03 Jan 2022 16:38:16 +0000
Message-ID: <153354.patch.3dbe4c15f2f5@nixpkgs.nixlore.dev>
In-Reply-To: <153354@nixpkgs.nixlore.dev>
References: <153354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153354/commits/3dbe4c15f2f5142444536ee7e8cc87a13ab1aa8f
X-GitHub-Login: steamwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index db368d585a0a..877ee0c21eaa 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,12 +1,12 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "8.2.3848";
+  version = "8.2.3993";
 
   src = fetchFromGitHub {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    sha256 = "sha256-U6xrEZbieRBU0FDdTloYdZzuNpJ9+Q7FZgfI+0SPEAQ=";
+    hash = "sha256-f6LrtZgxooWwCQZAFxViShuhu3cIxeQMgFqHfQXPmBs=";
   };
 
   enableParallelBuilding = true;
