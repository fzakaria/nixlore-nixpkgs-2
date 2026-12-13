From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 8.8.5 -> 8.8.6
Date: Sun, 13 Dec 2026 19:11:34 +0000
Message-ID: <601975.patch.9d4c8c4ad52a@nixpkgs.nixlore.dev>
In-Reply-To: <601975@nixpkgs.nixlore.dev>
References: <601975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601975/commits/9d4c8c4ad52a712a0ea9043d21be5676da1e5bf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snipe-it/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 1661c1a8ccbe..2a5207386263 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,16 +12,16 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.8.5";
+  version = "8.8.6";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bbGIl0Mc+LLjEyCeEyd2obkGG/sq+mQg6E5SMhk9ovw=";
+    hash = "sha256-aaicHJJ6L3hY2MQFXbu2UU1eU3gwBV6Ke3qYLzhVcag=";
   };
 
-  vendorHash = "sha256-POQC6fI73jF1QlG7+67ggRx5vcENWDHZzeoABmkc04o=";
+  vendorHash = "sha256-Lwt50+nxpHmnIf17eOiFgYTIZ3gnFJaymfh34IVyLmg=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
