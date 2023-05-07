From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning: 2.2.1 -> 2.2.2
Date: Sun, 07 May 2023 17:29:45 +0000
Message-ID: <230518.c1537499749@nixpkgs.nixlore.dev>
In-Reply-To: <230518@nixpkgs.nixlore.dev>
References: <230518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230518#issuecomment-1537499749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230518-to-release-22.11 origin/release-22.11
cd .worktree/backport-230518-to-release-22.11
git checkout -b backport-230518-to-release-22.11
ancref=$(git merge-base 51f728c05759c8f8ce140396d89ab0a8ad9da9de d5a991ee718727848ed38855017bef54b31dea2d)
git cherry-pick -x $ancref..d5a991ee718727848ed38855017bef54b31dea2d
```
