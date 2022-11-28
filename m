From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/90] Lower required version
Date: Mon, 28 Nov 2022 19:50:10 +0000
Message-ID: <203499.patch.bc22e1e645d8@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/bc22e1e645d89b2cc6e1a77bd2412ab138064311
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… so that it works against the upstream PR

I'll change the required version to an official release
if the PR is merged.
---
 pkgs/development/haskell-modules/lib/compose.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 232a44e8f958..5fcce036c943 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -478,7 +478,7 @@ rec {
   # This only works for packages that use `git` for their source.
   incremental = { interval }: pkg:
     let
-      requiredNixVersion = "2.12.0";
+      requiredNixVersion = "2.12.0pre20221128_32c182b";
       requiredGHCVersion = "9.4";
     in
       if builtins.compareVersions requiredNixVersion builtins.nixVersion == 1 then
