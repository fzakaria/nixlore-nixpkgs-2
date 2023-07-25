From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Tue, 25 Jul 2023 14:52:38 +0000
Message-ID: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The current version of this package replaced the `tor` binary shipped with briar-desktop with the system `tor` binary because the upstream binary does not work. `ldd` reports a broken dependency on `libzstd`. Instead of using this kind of workaround, I'm suggesting to just add `zstd` as a dependency to this package.

###### Things done

I'm a beginner with NixOS so I haven't been able to verify my changes actually work. Would appreciate if this could be tested by a more experienced person.

List of open PRs: https://github.com/NixOS/nixpkgs/pulls
Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions
-->

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245398
base-commit: 5150e29817fac10811f1084549209af9de5ef762
