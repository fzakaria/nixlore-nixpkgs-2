From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202302 -> 202305
Date: Sat, 08 Jul 2023 12:17:31 +0000
Message-ID: <241786.c1627202973@nixpkgs.nixlore.dev>
In-Reply-To: <241786@nixpkgs.nixlore.dev>
References: <241786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241786#issuecomment-1627202973
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241786-to-release-23.05 origin/release-23.05
cd .worktree/backport-241786-to-release-23.05
git checkout -b backport-241786-to-release-23.05
ancref=$(git merge-base 30a8e2f43bd834eaed9a4a32cbbbdd0436351681 2edeba8e6ca61315478ab265221cd4c4dcebe95b)
git cherry-pick -x $ancref..2edeba8e6ca61315478ab265221cd4c4dcebe95b
```
