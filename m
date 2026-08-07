From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] tmsu: fix version date
Date: Fri, 07 Aug 2026 01:26:03 +0000
Message-ID: <550063.patch.14768005ff61@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/14768005ff6136677f85ada3772098df1fb91d9e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807012603.ly2wS4K3SaN8kph0ZlY9oa5CfTwMaUvNv2hJ2IRofrs@z>

https://github.com/oniony/tmsu/commit/0bf4b8031cbeffc0347007d85647062953e90571 was made at 2022-11-30
---
 pkgs/by-name/tm/tmsu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tm/tmsu/package.nix b/pkgs/by-name/tm/tmsu/package.nix
index fb7e1fec4a6e..93e93ec46960 100644
--- a/pkgs/by-name/tm/tmsu/package.nix
+++ b/pkgs/by-name/tm/tmsu/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "tmsu";
-  version = "0.7.5-unstable-2024-06-08";
+  version = "0.7.5-unstable-2022-11-30";
 
   src = fetchFromGitHub {
     owner = "oniony";
