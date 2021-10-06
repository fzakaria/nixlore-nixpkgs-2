From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.282.1 -> 2.283.1
Date: Wed, 06 Oct 2021 08:58:36 +0000
Message-ID: <139023.c935787223@nixpkgs.nixlore.dev>
In-Reply-To: <139023@nixpkgs.nixlore.dev>
References: <139023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139023#issuecomment-935787223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139023-to-release-21.05 origin/release-21.05
cd .worktree/backport-139023-to-release-21.05
git checkout -b backport-139023-to-release-21.05
ancref=$(git merge-base ed4f741c9c7ff7d2283d216debd3a721fd1b6ec2 e095423d1b01e18fc315306619d3e7671a0d5655)
git cherry-pick -x $ancref..e095423d1b01e18fc315306619d3e7671a0d5655
```
