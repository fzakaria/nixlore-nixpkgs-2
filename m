From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] I am very stupid
Date: Mon, 20 Jun 2022 12:25:40 +0000
Message-ID: <178320.patch.6487964ad8dc@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/6487964ad8dc606cb9c14647b3d4c94d09439f64
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 59c71b5e13ca..fdfbc0280a14 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -72,7 +72,7 @@ in stdenv.mkDerivation {
     mapAttrsToConcatStringSep "\n"
       (name: attrs: with attrs; ''
         mkdir -p $(dirname $sourceRoot/${dest})
-        ln -s ${fetched} $sourceRoot/${dest}
+        cp -ar ${fetched} $sourceRoot/${dest}
         chmod -R u+w $sourceRoot/${dest}
         '')
       vendored;
