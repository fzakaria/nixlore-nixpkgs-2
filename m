From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-haskell.nix: Add xmonadctl to top-level haskell packages
Date: Mon, 11 Jul 2022 21:11:31 +0000
Message-ID: <181163.patch.d35d138439d3@nixpkgs.nixlore.dev>
In-Reply-To: <181163@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163/commits/d35d138439d315bdbe088c7d0f9a600e2515120b
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 0d4100c25c13..17ec8528e408 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -257,6 +257,7 @@ let
         vaultenv
         wstunnel
         xmobar
+        xmonadctl
         xmonad-with-packages
         yi
         zsh-git-prompt
