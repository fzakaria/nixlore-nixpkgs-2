From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ihaskell: remove unnecessary ihaskell-display package
Date: Tue, 04 May 2021 14:56:57 +0000
Message-ID: <121701.patch.c0f85b1d2624@nixpkgs.nixlore.dev>
In-Reply-To: <121701@nixpkgs.nixlore.dev>
References: <121701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121701/commits/c0f85b1d2624ef3d2d63c83746ec6a9f990ebd9d
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ihaskell/wrapper.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
index 875d5a8a4a8d..ec8261e5dec6 100644
--- a/pkgs/development/tools/haskell/ihaskell/wrapper.nix
+++ b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
@@ -4,7 +4,6 @@ let
     self.ihaskell
     (haskell.lib.doJailbreak self.ihaskell-blaze)
     (haskell.lib.doJailbreak self.ihaskell-diagrams)
-    (haskell.lib.doJailbreak self.ihaskell-display)
   ] ++ packages self);
   ihaskellSh = writeScriptBin "ihaskell-notebook" ''
     #! ${stdenv.shell}
