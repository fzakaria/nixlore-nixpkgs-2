From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: mark insecure
Date: Fri, 11 Mar 2022 19:08:55 +0000
Message-ID: <163674.c1065410656@nixpkgs.nixlore.dev>
In-Reply-To: <163674@nixpkgs.nixlore.dev>
References: <163674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163674#issuecomment-1065410656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163674-to-release-21.11 origin/release-21.11
cd .worktree/backport-163674-to-release-21.11
git checkout -b backport-163674-to-release-21.11
ancref=$(git merge-base 5416f2ecd5308e5a74b6bbcfc83f953a1ef61ca6 dde9e8d0706159a58f6cb985b3140f5bec33cf01)
git cherry-pick -x $ancref..dde9e8d0706159a58f6cb985b3140f5bec33cf01
```
