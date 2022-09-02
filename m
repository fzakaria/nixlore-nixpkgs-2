From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny: 2.1.2 -> 2.1.3
Date: Fri, 02 Sep 2022 12:13:08 +0000
Message-ID: <189198.c1235427752@nixpkgs.nixlore.dev>
In-Reply-To: <189198@nixpkgs.nixlore.dev>
References: <189198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189198#issuecomment-1235427752
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189198-to-release-22.05 origin/release-22.05
cd .worktree/backport-189198-to-release-22.05
git checkout -b backport-189198-to-release-22.05
ancref=$(git merge-base 034175e4bea4e4b735d35fd06e04213f0777d4ff f79fa1478902aaf4c832a50a1176018d36bb524c)
git cherry-pick -x $ancref..f79fa1478902aaf4c832a50a1176018d36bb524c
```
