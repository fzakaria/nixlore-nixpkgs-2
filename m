From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.133 -> 0.0.134
Date: Thu, 03 Mar 2022 18:14:40 +0000
Message-ID: <162648.c1058342125@nixpkgs.nixlore.dev>
In-Reply-To: <162648@nixpkgs.nixlore.dev>
References: <162648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162648#issuecomment-1058342125
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162648-to-release-21.11 origin/release-21.11
cd .worktree/backport-162648-to-release-21.11
git checkout -b backport-162648-to-release-21.11
ancref=$(git merge-base e30f7d613099e1d7ef713db10e55b0ccf20a5f87 d50924f33b55f74ee13ba0d4f218c38099ad84fa)
git cherry-pick -x $ancref..d50924f33b55f74ee13ba0d4f218c38099ad84fa
```
