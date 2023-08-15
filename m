From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commit-mono: 1.132 -> 1.134
Date: Tue, 15 Aug 2023 05:30:07 +0000
Message-ID: <249267.patch.61f33e8d5cbd@nixpkgs.nixlore.dev>
In-Reply-To: <249267@nixpkgs.nixlore.dev>
References: <249267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249267/commits/61f33e8d5cbd766c9fe3dce68e050de0f75f5db4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eigilnikolajsen/commit-mono/compare/1.132...1.134

Changelog: https://github.com/eigilnikolajsen/commit-mono/releases/tag/1.134
---
 pkgs/data/fonts/commit-mono/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/commit-mono/default.nix b/pkgs/data/fonts/commit-mono/default.nix
index 87d5f9dab25f..2dbccb5937e7 100644
--- a/pkgs/data/fonts/commit-mono/default.nix
+++ b/pkgs/data/fonts/commit-mono/default.nix
@@ -4,11 +4,11 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "commit-mono";
-  version = "1.132";
+  version = "1.134";
 
   src = fetchzip {
     url = "https://github.com/eigilnikolajsen/commit-mono/releases/download/${version}/CommitMono-${version}.zip";
-    sha256 = "sha256-a9zxzjfOFmqemSIb4Tav0l7YtKvbyizDy+1dwPuZ4d4=";
+    sha256 = "sha256-uOw5xwbLYYVDRfbzMwNn2xNYOOQ7Mqu8xRlsg4pArSs=";
     stripRoot = false;
   };
 
@@ -27,6 +27,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "An anonymous and neutral programming typeface focused on creating a better reading experience";
     homepage = "https://commitmono.com/";
+    changelog = "https://github.com/eigilnikolajsen/commit-mono/releases/tag/${version}";
     license = licenses.ofl;
     maintainers = [ maintainers.yoavlavi ];
     platforms = platforms.all;
