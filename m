From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-tools: 100.5.3 -> 100.5.4
Date: Mon, 25 Jul 2022 03:53:13 +0000
Message-ID: <182751.c1193541318@nixpkgs.nixlore.dev>
In-Reply-To: <182751@nixpkgs.nixlore.dev>
References: <182751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182751#issuecomment-1193541318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182751-to-release-22.05 origin/release-22.05
cd .worktree/backport-182751-to-release-22.05
git checkout -b backport-182751-to-release-22.05
ancref=$(git merge-base 6cce09ce7f12e039318168ccfb0344426e17eec8 15e860664e1e0d43de740888328f88e4ca24eab5)
git cherry-pick -x $ancref..15e860664e1e0d43de740888328f88e4ca24eab5
```
