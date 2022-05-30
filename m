From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspotify: remove
Date: Mon, 30 May 2022 07:17:03 +0000
Message-ID: <175369.c1140789585@nixpkgs.nixlore.dev>
In-Reply-To: <175369@nixpkgs.nixlore.dev>
References: <175369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175369#issuecomment-1140789585
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175369-to-release-22.05 origin/release-22.05
cd .worktree/backport-175369-to-release-22.05
git checkout -b backport-175369-to-release-22.05
ancref=$(git merge-base a78bc4244eaf61677b347a17fea699ff0623c7c4 1f402eec780bbbbe720cc46de98f02adc5770d92)
git cherry-pick -x $ancref..1f402eec780bbbbe720cc46de98f02adc5770d92
```
