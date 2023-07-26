From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twspace-crawler: 1.12.4 -> 1.12.6
Date: Wed, 26 Jul 2023 05:08:43 +0000
Message-ID: <245483.patch.b8ce54a61fe1@nixpkgs.nixlore.dev>
In-Reply-To: <245483@nixpkgs.nixlore.dev>
References: <245483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245483/commits/b8ce54a61fe10b2d6582c0c5614555b7834d2bb5
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HitomaruKonpaku/twspace-crawler/compare/339972a785a4074880a66be4ca4063e6b47ddfaa...fc415f4b889f93bdbf357e14f1a6bf3fc146aac9

Changelog: https://github.com/HitomaruKonpaku/twspace-crawler/blob/fc415f4b889f93bdbf357e14f1a6bf3fc146aac9/CHANGELOG.md
---
 pkgs/tools/misc/twspace-crawler/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/twspace-crawler/default.nix b/pkgs/tools/misc/twspace-crawler/default.nix
index a098d1af9ab9..693bd8794e02 100644
--- a/pkgs/tools/misc/twspace-crawler/default.nix
+++ b/pkgs/tools/misc/twspace-crawler/default.nix
@@ -2,16 +2,16 @@
 
 buildNpmPackage rec {
   pname = "twspace-crawler";
-  version = "1.12.4";
+  version = "1.12.6";
 
   src = fetchFromGitHub {
     owner = "HitomaruKonpaku";
     repo = "twspace-crawler";
-    rev = "339972a785a4074880a66be4ca4063e6b47ddfaa"; # version not tagged
-    hash = "sha256-YJXvBKvZ/Z1mRf6MW3JFqlK77+N+JM3OZZNSJyaaic4=";
+    rev = "fc415f4b889f93bdbf357e14f1a6bf3fc146aac9"; # version not tagged
+    hash = "sha256-25/VFbf6UJJKnDDCXuIfWSEgVD24SB3feLV0zF8DlBs=";
   };
 
-  npmDepsHash = "sha256-eVh+1pBAxB+tgS6b8Bd3gtxUK887djbZVVC4wM/5zZk=";
+  npmDepsHash = "sha256-4ZNFuOCdCh+H8tH8qKr2569wDFPOxaLfqmA6N3FNP84=";
 
   meta = with lib; {
     description = "Script to monitor & download Twitter Spaces 24/7";
