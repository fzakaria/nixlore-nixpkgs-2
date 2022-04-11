From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian: fix darwin hash
Date: Mon, 11 Apr 2022 22:44:00 +0000
Message-ID: <168339.patch.076209afea53@nixpkgs.nixlore.dev>
In-Reply-To: <168339@nixpkgs.nixlore.dev>
References: <168339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168339/commits/076209afea531b4e39982a5f980cd109fa0bbbd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 675db74f2ab4..94c03946a91e 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -25,7 +25,7 @@ let
   filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
   src = fetchurl {
     url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
-    sha256 = if stdenv.isDarwin then "128kgqkf54ljkglwqa6i0qnfqhhmsv7hwbaqnml95n5dzyxrbm4s" else "CF5BD1ihDgRc2+bxqEHZb8YcTduzgUMLX4yUek03+tY=";
+    sha256 = if stdenv.isDarwin then "0lnq5lpcvscfs96n98ic71q3l52vvji4sbzyr43gvgwhf05r8j2k" else "CF5BD1ihDgRc2+bxqEHZb8YcTduzgUMLX4yUek03+tY=";
   };
 
   icon = fetchurl {
