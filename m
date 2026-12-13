From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.11.0 -> 2026.11.1
Date: Sun, 13 Dec 2026 09:55:39 +0000
Message-ID: <600948.c7670117698@nixpkgs.nixlore.dev>
In-Reply-To: <600948@nixpkgs.nixlore.dev>
References: <600948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600948#issuecomment-7670117698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-600948-to-release-26.05 origin/release-26.05
cd .worktree/backport-600948-to-release-26.05
git switch --create backport-600948-to-release-26.05
git cherry-pick -x da62c4f682e09e9df6ece7dfad3b6b0bd0c5838d
```
