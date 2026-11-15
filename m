From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 8.1.0 -> 8.2.0
Date: Sun, 15 Nov 2026 23:16:15 +0000
Message-ID: <588792.patch.d8baa4ac419a@nixpkgs.nixlore.dev>
In-Reply-To: <588792@nixpkgs.nixlore.dev>
References: <588792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588792/commits/d8baa4ac419a09cf5ad44a9e6b77903df883476d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 2da6a625251c..c194347b43f5 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "8.1.0";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lnXTxuRzpfZNU10mytpw6EnfqiN5DZMGHT9k4LSEipQ=";
+    hash = "sha256-h4gn/uMQcwS1pn7F4o72H6OXGjh2BRu6c0+TM8+YhR8=";
   };
 
   # FindAptDec sets AptDec_FOUND but plugins/channelrx checks APT_FOUND,
