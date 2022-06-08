From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.0.3 -> 0.0.4
Date: Wed, 08 Jun 2022 13:56:53 +0000
Message-ID: <176569.c1149953552@nixpkgs.nixlore.dev>
In-Reply-To: <176569@nixpkgs.nixlore.dev>
References: <176569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176569#issuecomment-1149953552
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176569-to-release-21.11 origin/release-21.11
cd .worktree/backport-176569-to-release-21.11
git checkout -b backport-176569-to-release-21.11
ancref=$(git merge-base 9b345bc7fab742af8e7f193fc9198f114e86fff1 0106c4b15908ef927c81c43e00c448eaed71a731)
git cherry-pick -x $ancref..0106c4b15908ef927c81c43e00c448eaed71a731
```
