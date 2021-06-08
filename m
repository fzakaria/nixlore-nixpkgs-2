From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Kernels 2021-06-03
Date: Tue, 08 Jun 2021 18:26:27 +0000
Message-ID: <125469.c856996292@nixpkgs.nixlore.dev>
In-Reply-To: <125469@nixpkgs.nixlore.dev>
References: <125469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125469#issuecomment-856996292
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125469-to-release-20.09 origin/release-20.09
cd .worktree/backport-125469-to-release-20.09
git checkout -b backport-125469-to-release-20.09
ancref=$(git merge-base 718c1fb6540bab84ecac22601bc84d8350b8c088 73f7db3ecd9f2ca744ed82d7bfc954601c591350)
git cherry-pick -x $ancref..73f7db3ecd9f2ca744ed82d7bfc954601c591350
```
