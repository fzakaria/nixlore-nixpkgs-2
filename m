From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.46.1 -> 1.48.1
Date: Fri, 25 Aug 2023 08:48:23 +0000
Message-ID: <250648.c1693006707@nixpkgs.nixlore.dev>
In-Reply-To: <250648@nixpkgs.nixlore.dev>
References: <250648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250648#issuecomment-1693006707
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250648-to-release-23.05 origin/release-23.05
cd .worktree/backport-250648-to-release-23.05
git checkout -b backport-250648-to-release-23.05
ancref=$(git merge-base 68e9e3bcc526497daa625b853eeff515e893343d 4cb26e2c478443d508c7c66649ab72fc5009643b)
git cherry-pick -x $ancref..4cb26e2c478443d508c7c66649ab72fc5009643b
```
