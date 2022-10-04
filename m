From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove superherointj
Date: Tue, 04 Oct 2022 17:29:38 +0000
Message-ID: <194447.c1267329458@nixpkgs.nixlore.dev>
In-Reply-To: <194447@nixpkgs.nixlore.dev>
References: <194447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194447#issuecomment-1267329458
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194447-to-release-22.05 origin/release-22.05
cd .worktree/backport-194447-to-release-22.05
git checkout -b backport-194447-to-release-22.05
ancref=$(git merge-base be22a05cfe09f983dbc4578f483af92b7f49e434 2e19f2fa5391b3b30e9eace7b4b6a60926b828ae)
git cherry-pick -x $ancref..2e19f2fa5391b3b30e9eace7b4b6a60926b828ae
```
