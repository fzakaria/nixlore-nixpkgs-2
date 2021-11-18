From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: fix loading svg icons
Date: Thu, 18 Nov 2021 23:26:00 +0000
Message-ID: <139517.c973419667@nixpkgs.nixlore.dev>
In-Reply-To: <139517@nixpkgs.nixlore.dev>
References: <139517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139517#issuecomment-973419667
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139517-to-release-21.05 origin/release-21.05
cd .worktree/backport-139517-to-release-21.05
git checkout -b backport-139517-to-release-21.05
ancref=$(git merge-base b86b089c72f8f76d0128f2c132b4976a405e8c1b 516570d972f63cac6c5c72327c159a698e40ff47)
git cherry-pick -x $ancref..516570d972f63cac6c5c72327c159a698e40ff47
```
