From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-and-tools/hut/default.nix
Date: Wed, 23 Mar 2022 04:56:08 +0000
Message-ID: <165371.patch.179856f473db@nixpkgs.nixlore.dev>
In-Reply-To: <165371@nixpkgs.nixlore.dev>
References: <165371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165371/commits/179856f473db6be8417d296d3f8d7c94986657e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09a1998f2887b1702a50dc395c8f3338096e3327)
---
 .../version-management/git-and-tools/hut/default.nix             | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
index e9103f630c4a..ad0c02aa2e0d 100644
--- a/pkgs/applications/version-management/git-and-tools/hut/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hut/default.nix
@@ -39,6 +39,5 @@ buildGoModule {
     description = "A CLI tool for Sourcehut / sr.ht";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
   };
 }
