From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] haskell-updates: small fixes
Date: Wed, 12 May 2021 13:53:10 +0000
Message-ID: <122728.patch.efd291080d09@nixpkgs.nixlore.dev>
In-Reply-To: <122728@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728/commits/efd291080d09150c3c13e1cec2643f63043c1b2e
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/HACKING.md | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 2c1f13763284..3f1baa7a4346 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -63,7 +63,7 @@ I will aim to merge this PR **by 2021-TODO-TODO**. If I can merge it earlier, th
 Our workflow is currently described at `pkgs/development/haskell-modules/HACKING.md`.
 
 The short version is this:
-* We regularly update the stackage and hackage pins on `haskell-updates` (normally at the beginning of a merge window).
+* We regularly update the Stackage and Hackage pins on `haskell-updates` (normally at the beginning of a merge window).
 * The community fixes builds of Haskell packages on that branch.
 * We aim at at least one merge of `haskell-updates` into `master` every two weeks.
 * We only do the merge if the `mergeable` job is succeeding on hydra.
@@ -208,8 +208,9 @@ Here are some additional tips that didn't fit in above.
     mass-rebuilds on the `haskell-updates` jobset.
 
 -   Make sure never to update the Hackage package hashes in
-    `pkgs/data/misc/hackage/`, or the pinned Stackage Nightly versions on the
-    release branches (like `release-21.05`).
+    [`pkgs/data/misc/hackage/`](../../../pkgs/data/misc/hackage/), or the
+    pinned Stackage Nightly versions on the release branches (like
+    `release-21.05`).
 
     This means that the
     [`update-hackage.sh`](../../../maintainers/scripts/haskell/update-hackage.sh)
@@ -219,7 +220,7 @@ Here are some additional tips that didn't fit in above.
 
     However, changing other files in `./.` and regenerating the package set is encouraged.
     This can be done with
-    [`regenerated-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerated-hackage-packages.sh)
+    [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh)
     as described above.
 
 ## Contributor Workflow
