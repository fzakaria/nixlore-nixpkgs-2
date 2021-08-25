From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.16.0 -> 0.16.2
Date: Wed, 25 Aug 2021 18:23:13 +0000
Message-ID: <135361.c905769376@nixpkgs.nixlore.dev>
In-Reply-To: <135361@nixpkgs.nixlore.dev>
References: <135361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135361#issuecomment-905769376
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135361-to-release-21.05 origin/release-21.05
cd .worktree/backport-135361-to-release-21.05
git checkout -b backport-135361-to-release-21.05
ancref=$(git merge-base 8f27e517a23a808289b79a6c954945ea6c8efc94 6df214b21bfeda09736abe3b72658a0b9f337caf)
git cherry-pick -x $ancref..6df214b21bfeda09736abe3b72658a0b9f337caf
```
