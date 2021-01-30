From: "Linus Arver" <linusarver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/data/fonts/kreative-square-fonts/default.nix
Date: Sat, 30 Jan 2021 01:56:41 +0000
Message-ID: <111238.patch.ee7a4d1c4276@nixpkgs.nixlore.dev>
In-Reply-To: <111238@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238/commits/ee7a4d1c427623d3c86d8b31404421ccdd8d266a
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address comments.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/kreative-square-fonts/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
index c578a68f00a1..449b23f04d49 100644
--- a/pkgs/data/fonts/kreative-square-fonts/default.nix
+++ b/pkgs/data/fonts/kreative-square-fonts/default.nix
@@ -2,8 +2,6 @@
 
 fetchFromGitHub {
   pname = "kreative-square-fonts";
-  # Upstream does not provide a version.
-  version = "unstable-2021-01-29";
 
   owner = "kreativekorp";
   repo = "open-relay";
