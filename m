From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.66 -> 0.9.68
Date: Mon, 07 Feb 2022 03:04:57 +0000
Message-ID: <158360.c1031025114@nixpkgs.nixlore.dev>
In-Reply-To: <158360@nixpkgs.nixlore.dev>
References: <158360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158360#issuecomment-1031025114
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158360-to-release-21.11 origin/release-21.11
cd .worktree/backport-158360-to-release-21.11
git checkout -b backport-158360-to-release-21.11
ancref=$(git merge-base 137291eaa6ecf42c15912278a1317a56e71eb460 36b1dedddd1b63d83129856ea52f0208f99c672c)
git cherry-pick -x $ancref..36b1dedddd1b63d83129856ea52f0208f99c672c
```
