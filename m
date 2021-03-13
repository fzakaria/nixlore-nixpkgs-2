From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] Revert "go_1_14: set knownVulnerabilities"
Date: Sat, 13 Mar 2021 09:16:52 +0000
Message-ID: <116157.patch.e9adbcd0ed69@nixpkgs.nixlore.dev>
In-Reply-To: <116157@nixpkgs.nixlore.dev>
References: <116157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116157/commits/e9adbcd0ed69c914568899a73d782323af445b1e
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 38eaa62f28384bc5f6c394e2a99bd6a4913fc71f.
---
 pkgs/development/compilers/go/1.14.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
index dd99cb1264ec..a53bb8d0ac55 100644
--- a/pkgs/development/compilers/go/1.14.nix
+++ b/pkgs/development/compilers/go/1.14.nix
@@ -248,8 +248,5 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.linux ++ platforms.darwin;
-    knownVulnerabilities = [
-      "Support for Go 1.14 ended with the release of Go 1.16: https://golang.org/doc/devel/release.html#policy"
-    ];
   };
 }
