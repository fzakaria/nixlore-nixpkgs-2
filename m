From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 5.9 -> 5.9.2
Date: Sat, 19 Mar 2022 22:48:13 +0000
Message-ID: <164804.c1073124258@nixpkgs.nixlore.dev>
In-Reply-To: <164804@nixpkgs.nixlore.dev>
References: <164804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164804#issuecomment-1073124258
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164804-to-release-21.11 origin/release-21.11
cd .worktree/backport-164804-to-release-21.11
git checkout -b backport-164804-to-release-21.11
ancref=$(git merge-base 2768178711651c530f36421a022c59753068304b f7563d829596519afd058c3a88f0c8f803b71947)
git cherry-pick -x $ancref..f7563d829596519afd058c3a88f0c8f803b71947
```
