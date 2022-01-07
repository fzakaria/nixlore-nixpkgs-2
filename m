From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.1.0 -> 5.1.1
Date: Fri, 07 Jan 2022 08:59:40 +0000
Message-ID: <153648.c1007241986@nixpkgs.nixlore.dev>
In-Reply-To: <153648@nixpkgs.nixlore.dev>
References: <153648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153648#issuecomment-1007241986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-153648-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-153648-to-staging-21.11
git checkout -b backport-153648-to-staging-21.11
ancref=$(git merge-base b94d6a297c4b4a062fb1c8ddf761b1ffe8d398e8 2cb945d526347aeb5a0ec96edef5f41c6562bd4f)
git cherry-pick -x $ancref..2cb945d526347aeb5a0ec96edef5f41c6562bd4f
```
