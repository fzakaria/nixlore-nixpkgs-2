From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1
Date: Sat, 08 Jul 2023 12:26:00 +0000
Message-ID: <239030.c1627212779@nixpkgs.nixlore.dev>
In-Reply-To: <239030@nixpkgs.nixlore.dev>
References: <239030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239030#issuecomment-1627212779
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239030-to-release-23.05 origin/release-23.05
cd .worktree/backport-239030-to-release-23.05
git checkout -b backport-239030-to-release-23.05
ancref=$(git merge-base 15dba0925ed95aa79b8a264e7d0b7b62041512f0 ddd0723d15119ca22d41627fcc4ad58a39b0cc73)
git cherry-pick -x $ancref..ddd0723d15119ca22d41627fcc4ad58a39b0cc73
```
