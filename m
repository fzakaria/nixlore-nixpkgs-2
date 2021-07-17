From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/61] haskell-updates: add documentation for onboarding new member
Date: Sat, 17 Jul 2021 05:29:57 +0000
Message-ID: <130424.patch.7c1347975e66@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424/commits/7c1347975e6605eecd6e7fbcb4b6cf2875a46826
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/HACKING.md | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 34678328c74c..37bd5544fe1b 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -295,9 +295,17 @@ Here are some additional tips that didn't fit in above.
         [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell)
         team.  You may need to ask someone in the NixOS organization
         to do this, like [@domenkozar](https://github.com/domenkozar).
-        This gives the new member access to repos like
+        This gives the new member access to the GitHub repos like
         [cabal2nix](https://github.com/NixOS/cabal2nix).
 
+    1.  Add the person as a maintainer for the following packages
+        on Hackage:
+        - https://hackage.haskell.org/package/cabal2nix
+        - https://hackage.haskell.org/package/distribution-nixpkgs
+        - https://hackage.haskell.org/package/hackage-db
+        - https://hackage.haskell.org/package/jailbreak-cabal
+        - https://hackage.haskell.org/package/language-nix
+
     1.  Add the person to the `haskell` team in
         [`maintainers/team-list.nix`](../../../maintainers/team-list.nix).
         This team is responsible for some important packages in
