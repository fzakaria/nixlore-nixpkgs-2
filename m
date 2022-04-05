From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: Work around hoogle generation failure
Date: Tue, 05 Apr 2022 11:06:46 +0000
Message-ID: <127028.c1088570959@nixpkgs.nixlore.dev>
In-Reply-To: <127028@nixpkgs.nixlore.dev>
References: <127028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127028#issuecomment-1088570959
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-127028-to-release-21.11 origin/release-21.11
cd .worktree/backport-127028-to-release-21.11
git checkout -b backport-127028-to-release-21.11
ancref=$(git merge-base 4327400c1b4caa98c6b9fb95d6f82d773885a87e d8daa7af738311a68bacf5af1e4ff9e246a13e47)
git cherry-pick -x $ancref..d8daa7af738311a68bacf5af1e4ff9e246a13e47
```
