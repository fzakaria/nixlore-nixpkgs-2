From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: init at 0.4.2
Date: Sun, 04 Sep 2022 20:52:01 +0000
Message-ID: <185494.c1236413273@nixpkgs.nixlore.dev>
In-Reply-To: <185494@nixpkgs.nixlore.dev>
References: <185494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185494#issuecomment-1236413273
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185494-to-release-22.05 origin/release-22.05
cd .worktree/backport-185494-to-release-22.05
git checkout -b backport-185494-to-release-22.05
ancref=$(git merge-base 055fc94e8126ecbedf1baef9dd044ccfd6e13eb4 0acdbd8c6b617d8c6f65dece034f5633920d0331)
git cherry-pick -x $ancref..0acdbd8c6b617d8c6f65dece034f5633920d0331
```
