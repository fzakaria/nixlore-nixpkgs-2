From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: use jfrog mirror instead of bintray
Date: Mon, 20 Jun 2022 17:10:02 +0000
Message-ID: <178233.c1160677374@nixpkgs.nixlore.dev>
In-Reply-To: <178233@nixpkgs.nixlore.dev>
References: <178233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178233#issuecomment-1160677374
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-178233-to-release-21.11 origin/release-21.11
cd .worktree/backport-178233-to-release-21.11
git checkout -b backport-178233-to-release-21.11
ancref=$(git merge-base 849bf88af107eeb0135433fa6f577e6f4efe36a2 f806c5114c0385242e4e35e0f29cd87dd0127315)
git cherry-pick -x $ancref..f806c5114c0385242e4e35e0f29cd87dd0127315
```
