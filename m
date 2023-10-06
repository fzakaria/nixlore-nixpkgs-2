From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_4: drop (EOL)
Date: Fri, 06 Oct 2023 22:35:39 +0000
Message-ID: <258569.c1751470696@nixpkgs.nixlore.dev>
In-Reply-To: <258569@nixpkgs.nixlore.dev>
References: <258569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258569#issuecomment-1751470696
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258569-to-release-23.05 origin/release-23.05
cd .worktree/backport-258569-to-release-23.05
git checkout -b backport-258569-to-release-23.05
ancref=$(git merge-base 93413662da9ffc50e5553c7b11410e9a96c43f01 ae3682cb17b93d2d3bedf4be439c4a9688760881)
git cherry-pick -x $ancref..ae3682cb17b93d2d3bedf4be439c4a9688760881
```
