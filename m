From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/haskell-modules/configuration-nix.nix
Date: Mon, 17 Jan 2022 14:57:48 +0000
Message-ID: <155382.patch.2bf681223363@nixpkgs.nixlore.dev>
In-Reply-To: <155382@nixpkgs.nixlore.dev>
References: <155382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155382/commits/2bf6812233632d9fea2011468c5faf0220d8c501
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index fb3b8d57c3f1..4198cf11c22d 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -820,7 +820,7 @@ self: super: builtins.intersectAttrs super {
 
   hlint = overrideCabal (drv: {
     postInstall = ''
-      install -Dm644 data/hlint.1 -t "$out/share/man"
+      install -Dm644 data/hlint.1 -t "$out/share/man/man1"
     '' + drv.postInstall or "";
   }) super.hlint;
 
