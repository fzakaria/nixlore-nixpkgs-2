From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php80: 8.0.16 -> 8.0.17
Date: Wed, 23 Mar 2022 17:08:31 +0000
Message-ID: <164576.c1076585267@nixpkgs.nixlore.dev>
In-Reply-To: <164576@nixpkgs.nixlore.dev>
References: <164576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164576#issuecomment-1076585267
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164576-to-release-21.11 origin/release-21.11
cd .worktree/backport-164576-to-release-21.11
git checkout -b backport-164576-to-release-21.11
ancref=$(git merge-base 5855ff74f511423e3e2646248598b3ffff229223 a5911f15973f01567d104dd2944b58bea9830322)
git cherry-pick -x $ancref..a5911f15973f01567d104dd2944b58bea9830322
```
