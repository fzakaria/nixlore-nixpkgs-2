From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.go-nvim: init at 2023-02-19
Date: Tue, 21 Feb 2023 11:48:19 +0000
Message-ID: <217372.c1438342448@nixpkgs.nixlore.dev>
In-Reply-To: <217372@nixpkgs.nixlore.dev>
References: <217372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217372#issuecomment-1438342448
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-217372-to-release-22.11 origin/release-22.11
cd .worktree/backport-217372-to-release-22.11
git checkout -b backport-217372-to-release-22.11
ancref=$(git merge-base 5ab8b5ae26e6a4b781bdebdfd131c054f0b96e70 bfb63ef47f5a55939cf42d4e34e857f42ee9451a)
git cherry-pick -x $ancref..bfb63ef47f5a55939cf42d4e34e857f42ee9451a
```
