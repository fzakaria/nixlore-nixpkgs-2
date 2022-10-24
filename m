From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: fix double wrap
Date: Mon, 24 Oct 2022 16:11:37 +0000
Message-ID: <182329.c1289269086@nixpkgs.nixlore.dev>
In-Reply-To: <182329@nixpkgs.nixlore.dev>
References: <182329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182329#issuecomment-1289269086
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182329-to-release-22.05 origin/release-22.05
cd .worktree/backport-182329-to-release-22.05
git checkout -b backport-182329-to-release-22.05
ancref=$(git merge-base a50594822c73de196d148991eb110f6484fd123b f411f4ae7a034e654b603c16c25ec10c33869af5)
git cherry-pick -x $ancref..f411f4ae7a034e654b603c16c25ec10c33869af5
```
