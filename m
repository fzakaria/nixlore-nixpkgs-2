From: "fuzzypixelz" <mazouz-2002@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ant-dracula-theme: remove erroneous alias
Date: Sat, 09 Jan 2021 04:17:30 +0000
Message-ID: <108826.patch.8a4ddb2c972c@nixpkgs.nixlore.dev>
In-Reply-To: <108826@nixpkgs.nixlore.dev>
References: <108826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108826/commits/8a4ddb2c972c62ff94b013252a7764b90e67928c
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8693c7f76d7..66bf5dfa0828 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -737,8 +737,6 @@ mapAliases ({
   riot-desktop = throw "riot-desktop is now element-desktop!";
   riot-web = throw "riot-web is now element-web";
 
-  ant-dracula-theme = throw "ant-dracula-theme is now dracula-theme, and theme name is Dracula instead of Ant-Dracula.";
-
   /* If these are in the scope of all-packages.nix, they cause collisions
   between mixed versions of qt. See:
   https://github.com/NixOS/nixpkgs/pull/101369 */
