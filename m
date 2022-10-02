From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 14:00:06 +0000
Message-ID: <194070.r1127649037@nixpkgs.nixlore.dev>
In-Reply-To: <194070@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#pullrequestreview-1127649037
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs!

Two improvements:
1. Adding yourself to the maintainers list should be a separate commit (same pull-request is ok).
2. nixpkgs has a required commit message format for new packages, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)

To make these changes, use these git commands (approximately):

```bash
git reset HEAD~1
git add maintainers/maintainer-list.nix
git commit -m "maintainers: add nullishamy"
git add pkgs/tools/misc/owofetch/default.nix
git add pkgs/top-level/all-packages.nix
git commit -m "owofetch: init at 0.3.1"
git push --force
```
