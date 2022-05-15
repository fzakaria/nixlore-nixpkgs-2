From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.66.2 -> 1.67.1
Date: Sun, 15 May 2022 02:36:07 +0000
Message-ID: <173074.c1126847054@nixpkgs.nixlore.dev>
In-Reply-To: <173074@nixpkgs.nixlore.dev>
References: <173074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173074#issuecomment-1126847054
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173074-to-release-21.11 origin/release-21.11
cd .worktree/backport-173074-to-release-21.11
git checkout -b backport-173074-to-release-21.11
ancref=$(git merge-base 5c65358c41875115386b27dcfa4e3c5942e92185 21f9e5c728fb9342724804fbdd66b3e6bd938413)
git cherry-pick -x $ancref..21f9e5c728fb9342724804fbdd66b3e6bd938413
```
