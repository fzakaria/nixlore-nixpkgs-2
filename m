From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.14.3 -> 1.14.4
Date: Fri, 29 Sep 2023 12:55:02 +0000
Message-ID: <257497.c1740853714@nixpkgs.nixlore.dev>
In-Reply-To: <257497@nixpkgs.nixlore.dev>
References: <257497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257497#issuecomment-1740853714
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257497-to-release-23.05 origin/release-23.05
cd .worktree/backport-257497-to-release-23.05
git checkout -b backport-257497-to-release-23.05
ancref=$(git merge-base ba07d3384385e84f32e26f30975a25a2bdb03adf 86325809c7a6d5c7c184de689d671550bd862eca)
git cherry-pick -x $ancref..86325809c7a6d5c7c184de689d671550bd862eca
```
