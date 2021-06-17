From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Thu, 17 Jun 2021 01:28:34 +0000
Message-ID: <125328.c862843970@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-862843970
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125328-to-release-21.05 origin/release-21.05
cd .worktree/backport-125328-to-release-21.05
git checkout -b backport-125328-to-release-21.05
ancref=$(git merge-base 5c0c8d2704a15b029e69838a0b3835312a99e348 6dd48baa8537f3db77764a43ed2958730043b80b)
git cherry-pick -x $ancref..6dd48baa8537f3db77764a43ed2958730043b80b
```
