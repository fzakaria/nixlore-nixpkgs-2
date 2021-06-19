From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.system-monitor: 2021-05-04 -> 2021-06-19
Date: Sat, 19 Jun 2021 21:02:26 +0000
Message-ID: <127484.c864463272@nixpkgs.nixlore.dev>
In-Reply-To: <127484@nixpkgs.nixlore.dev>
References: <127484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127484#issuecomment-864463272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127484-to-release-21.05 origin/release-21.05
cd .worktree/backport-127484-to-release-21.05
git checkout -b backport-127484-to-release-21.05
ancref=$(git merge-base a632733e4b654014386fefb006e7983d018ed8a7 7073a3722fc0173da59012f751ea7192be03aa4f)
git cherry-pick -x $ancref..7073a3722fc0173da59012f751ea7192be03aa4f
```
