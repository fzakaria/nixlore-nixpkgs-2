From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.11.0 -> 1.11.1
Date: Sun, 31 Jul 2022 12:57:09 +0000
Message-ID: <182375.c1200420035@nixpkgs.nixlore.dev>
In-Reply-To: <182375@nixpkgs.nixlore.dev>
References: <182375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182375#issuecomment-1200420035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182375-to-release-22.05 origin/release-22.05
cd .worktree/backport-182375-to-release-22.05
git checkout -b backport-182375-to-release-22.05
ancref=$(git merge-base 98b4daa99479669058c9322cd02705d404a2def6 40e28a7df44c87735cc59e599caf2b8b740ced5d)
git cherry-pick -x $ancref..40e28a7df44c87735cc59e599caf2b8b740ced5d
```
