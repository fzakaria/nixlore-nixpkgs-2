From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/73] haskell.packages: regenerate package set
Date: Wed, 19 May 2021 12:44:03 +0000
Message-ID: <123682.patch.d68632f5fd42@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682/commits/d68632f5fd42a94330b7770899c1a2c70484ef5f
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7f318f5cb162..6b8be688ed7c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -188408,6 +188408,7 @@ self: {
        ];
        description = "Generate nix sources expr for the latest version of packages";
        license = lib.licenses.mit;
+       maintainers = with lib.maintainers; [ berberman ];
      }) {};
 
   "nvim-hs" = callPackage
