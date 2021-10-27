From: "Giang Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Revert "maintainers: add giang"
Date: Wed, 27 Oct 2021 01:59:06 +0000
Message-ID: <143066.patch.b21161a701b8@nixpkgs.nixlore.dev>
In-Reply-To: <143066@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066/commits/b21161a701b8d98dd010358feef9724345d8b3c3
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b0104335bc32c2919b2188fcea3169d580912650.
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 585a81049710..fd24dfdabaef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13000,11 +13000,5 @@
     github = "mbprtpmnr";
     githubId = 88109321;
   };
-  giang = {
-    name = "Giang Nguyen";
-    email = "giang.nghg@gmail.com";
-    github = "giang-nghg";
-    githubId = 747633;
-  };
 
 }
