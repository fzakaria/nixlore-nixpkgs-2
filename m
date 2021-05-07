From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Fri, 07 May 2021 22:01:54 +0000
Message-ID: <122117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### This Merge

This is the regularly happening merge of the `haskell-updates` branch into `master`.

This branch is being continually build and tested by hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.

I will aim to merge this PR **until 2021-05-14**. If I can merge it earlier, there might be successor PRs in that time window. As part of our rotation @cdepillabout will continue these merges from 2021-05-15 to 2021-05-28.

### haskellPackages Workflow Summary

Our workflow is currently described at https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830816599.

The short version is this:
* We regularly update the stackage and hackage pins on `haskell-updates` (normally at the beginning of a merge window).
* The community fixes builds of Haskell packages on that branch.
* We aim at at least one merge of `haskell-updates` into `master` every two weeks.
* We only do the merge if the `mergeable` job is succeeding on hydra.
* If a maintained package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)
---
This is the follow-up to #121627.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122117
base-commit: 7c4e0e3a90e099e0e171ba98440cdc59b60ac5c1
