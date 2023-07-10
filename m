From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: unstable-2023-05-19 -> unstable-2023-07-10
Date: Mon, 10 Jul 2023 22:49:02 +0000
Message-ID: <242661.c1629833644@nixpkgs.nixlore.dev>
In-Reply-To: <242661@nixpkgs.nixlore.dev>
References: <242661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242661#issuecomment-1629833644
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-242661-to-release-23.05 origin/release-23.05
cd .worktree/backport-242661-to-release-23.05
git checkout -b backport-242661-to-release-23.05
ancref=$(git merge-base 875d1541af0e58df36c2c7331633625b6694437e 1662bdeff58b6ac3e28b733430377578615623ee)
git cherry-pick -x $ancref..1662bdeff58b6ac3e28b733430377578615623ee
```
