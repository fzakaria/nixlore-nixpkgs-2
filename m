From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.17.3 -> 3.0.18
Date: Thu, 08 Dec 2022 20:16:15 +0000
Message-ID: <204058.c1343302550@nixpkgs.nixlore.dev>
In-Reply-To: <204058@nixpkgs.nixlore.dev>
References: <204058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204058#issuecomment-1343302550
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204058-to-release-22.05 origin/release-22.05
cd .worktree/backport-204058-to-release-22.05
git checkout -b backport-204058-to-release-22.05
ancref=$(git merge-base 2ba541655f8b094f1830a5e1dae7551f8f704c4a 795fc6368245a7c0bc050396ab22a88af416248a)
git cherry-pick -x $ancref..795fc6368245a7c0bc050396ab22a88af416248a
```
