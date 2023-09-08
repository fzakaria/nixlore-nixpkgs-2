From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.4 -> 1.2.6
Date: Fri, 08 Sep 2023 12:03:13 +0000
Message-ID: <252546.c1711561998@nixpkgs.nixlore.dev>
In-Reply-To: <252546@nixpkgs.nixlore.dev>
References: <252546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252546#issuecomment-1711561998
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252546-to-release-23.05 origin/release-23.05
cd .worktree/backport-252546-to-release-23.05
git checkout -b backport-252546-to-release-23.05
ancref=$(git merge-base f94a435d867cad6f95ca6a721142ebd5a7bdc6f6 2bea2ad23b89dad5e760a0dad6465a3b5fbe2eed)
git cherry-pick -x $ancref..2bea2ad23b89dad5e760a0dad6465a3b5fbe2eed
```
