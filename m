From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: 1.0.7 -> 1.1.0
Date: Sat, 09 Oct 2021 19:04:38 +0000
Message-ID: <141126.c939347038@nixpkgs.nixlore.dev>
In-Reply-To: <141126@nixpkgs.nixlore.dev>
References: <141126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141126#issuecomment-939347038
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141126-to-release-21.05 origin/release-21.05
cd .worktree/backport-141126-to-release-21.05
git checkout -b backport-141126-to-release-21.05
ancref=$(git merge-base 80404a23c94a742b86268c4317746f1b9fd14a51 9044534a8dd73df87ef35e604d7212f876988b02)
git cherry-pick -x $ancref..9044534a8dd73df87ef35e604d7212f876988b02
```
