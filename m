From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.0.13 -> 2.0.14
Date: Tue, 08 Jun 2021 12:02:35 +0000
Message-ID: <124267.c856704121@nixpkgs.nixlore.dev>
In-Reply-To: <124267@nixpkgs.nixlore.dev>
References: <124267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124267#issuecomment-856704121
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-124267-to-release-20.09 origin/release-20.09
cd .worktree/backport-124267-to-release-20.09
git checkout -b backport-124267-to-release-20.09
ancref=$(git merge-base 27f8d4c36244968bd9565bcb663ff2307beab922 40dd7e38cca5a7b041edeebd2d15bb2834c04d43)
git cherry-pick -x $ancref..40dd7e38cca5a7b041edeebd2d15bb2834c04d43
```
