From: "Jade" <git@schrottkatze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] karton: corrected maintainer-list entry
Date: Sun, 05 Mar 2023 18:06:49 +0000
Message-ID: <219719.patch.e0cb178f1c83@nixpkgs.nixlore.dev>
In-Reply-To: <219719@nixpkgs.nixlore.dev>
References: <219719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219719/commits/e0cb178f1c83d9eae5c6e86d7473e148f8618a2d
X-GitHub-Login: schrottkatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The githubId value was missing, so the evaluation failed.
---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1971d601966a..48c7febc5567 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13295,6 +13295,7 @@
   schrottkatze = {
     email = "contact-nixpkgs@schrottkatze.de";
     github = "obsidianical";
+    githubId = 68819302;
     matrix = "@obsidianical:matrix.org";
     name = "Schrottkatze";
   };
