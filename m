From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.5 -> 1.9.6
Date: Tue, 08 Nov 2022 19:16:33 +0000
Message-ID: <199987.c1307713609@nixpkgs.nixlore.dev>
In-Reply-To: <199987@nixpkgs.nixlore.dev>
References: <199987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199987#issuecomment-1307713609
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199987-to-release-22.05 origin/release-22.05
cd .worktree/backport-199987-to-release-22.05
git checkout -b backport-199987-to-release-22.05
ancref=$(git merge-base 25eeb4785c80a41a7ab8aca9b6d4237132bc4bc5 e8805267fe7f1bb6a688a16765a3b368472479e5)
git cherry-pick -x $ancref..e8805267fe7f1bb6a688a16765a3b368472479e5
```
