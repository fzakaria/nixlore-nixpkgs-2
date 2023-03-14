From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.76.0.23062 -> 1.76.1.23069
Date: Tue, 14 Mar 2023 00:48:51 +0000
Message-ID: <220992.c1467178350@nixpkgs.nixlore.dev>
In-Reply-To: <220992@nixpkgs.nixlore.dev>
References: <220992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220992#issuecomment-1467178350
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220992-to-release-22.11 origin/release-22.11
cd .worktree/backport-220992-to-release-22.11
git checkout -b backport-220992-to-release-22.11
ancref=$(git merge-base 07f14e42c41820b056fd8cb48dccc7e0b8f76cbe 5a581ef36611841605810a4073f9f0dcdf2c234b)
git cherry-pick -x $ancref..5a581ef36611841605810a4073f9f0dcdf2c234b
```
