From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: 12.22.1 -> 12.22.2, 14.17.1 -> 14.17.2, 16.4.0 -> 16.4.1
Date: Fri, 02 Jul 2021 23:35:25 +0000
Message-ID: <128928.c873303989@nixpkgs.nixlore.dev>
In-Reply-To: <128928@nixpkgs.nixlore.dev>
References: <128928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128928#issuecomment-873303989
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128928-to-release-21.05 origin/release-21.05
cd .worktree/backport-128928-to-release-21.05
git checkout -b backport-128928-to-release-21.05
ancref=$(git merge-base 2e672ed71afb9d0cea962b694ddb4e63a9ee00eb 39916f933ebef93e473115c5160e285d76d30133)
git cherry-pick -x $ancref..39916f933ebef93e473115c5160e285d76d30133
```
