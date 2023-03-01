From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88x2bu: 2022-12-17 -> 2023-02-24
Date: Wed, 01 Mar 2023 04:10:34 +0000
Message-ID: <218536.c1449309382@nixpkgs.nixlore.dev>
In-Reply-To: <218536@nixpkgs.nixlore.dev>
References: <218536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218536#issuecomment-1449309382
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218536-to-release-22.11 origin/release-22.11
cd .worktree/backport-218536-to-release-22.11
git checkout -b backport-218536-to-release-22.11
ancref=$(git merge-base 1769f295d8d3254cb458000f54b966099e24bc5d 2ce6d7392a8bb235fce03c0b9ef3157f86217b45)
git cherry-pick -x $ancref..2ce6d7392a8bb235fce03c0b9ef3157f86217b45
```
