From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.17.9 -> 5.18
Date: Wed, 25 May 2022 21:00:52 +0000
Message-ID: <174091.c1137844157@nixpkgs.nixlore.dev>
In-Reply-To: <174091@nixpkgs.nixlore.dev>
References: <174091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174091#issuecomment-1137844157
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174091-to-release-21.11 origin/release-21.11
cd .worktree/backport-174091-to-release-21.11
git checkout -b backport-174091-to-release-21.11
ancref=$(git merge-base ad532c1d80c5a78804894a5db3fcca5dfd1d5851 fa7ae8876f0b6bd05262a6be12ccd1fc551ed25d)
git cherry-pick -x $ancref..fa7ae8876f0b6bd05262a6be12ccd1fc551ed25d
```
