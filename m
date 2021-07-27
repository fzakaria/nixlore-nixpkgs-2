From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Kernels 2021-06-03
Date: Tue, 27 Jul 2021 11:42:12 +0000
Message-ID: <125469.c887441716@nixpkgs.nixlore.dev>
In-Reply-To: <125469@nixpkgs.nixlore.dev>
References: <125469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125469#issuecomment-887441716
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125469-to-release-21.05 origin/release-21.05
cd .worktree/backport-125469-to-release-21.05
git checkout -b backport-125469-to-release-21.05
ancref=$(git merge-base 718c1fb6540bab84ecac22601bc84d8350b8c088 73f7db3ecd9f2ca744ed82d7bfc954601c591350)
git cherry-pick -x $ancref..73f7db3ecd9f2ca744ed82d7bfc954601c591350
```
