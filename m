From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.3.2 -> 2.3.3
Date: Wed, 06 Apr 2022 09:42:35 +0000
Message-ID: <167299.c1090068905@nixpkgs.nixlore.dev>
In-Reply-To: <167299@nixpkgs.nixlore.dev>
References: <167299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167299#issuecomment-1090068905
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167299-to-release-21.11 origin/release-21.11
cd .worktree/backport-167299-to-release-21.11
git checkout -b backport-167299-to-release-21.11
ancref=$(git merge-base d240ca09aa43b3650da8b5b5ebc77053e7ecbaf6 a18a398b17a6eeac2000507beeb4c7be5ec344c0)
git cherry-pick -x $ancref..a18a398b17a6eeac2000507beeb4c7be5ec344c0
```
