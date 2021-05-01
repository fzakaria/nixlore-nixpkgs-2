From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github/workflows/format-comment: init
Date: Sat, 01 May 2021 09:24:45 +0000
Message-ID: <121379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Workflow to format the changes made in a PR when someone with write access
comments `/format`. Uses git-filter-tree to not insert any unneeded commits
but rather rewrite such that all commits appear as if they've always been
properly formatted. Based on the `/rebase` workflow.

Can be seen in action here: https://github.com/Synthetica9/nixpkgs-format-testbed/pull/13

Related: https://github.com/NixOS/nixpkgs/issues/120832 https://github.com/NixOS/nixpkgs/pull/121306

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121379
base-commit: ada3e19b7a20424381a75e109ced34e59054e1d7
