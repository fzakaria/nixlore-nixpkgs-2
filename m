From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxHardened 2021-09-17
Date: Fri, 17 Sep 2021 13:06:50 +0000
Message-ID: <138204.c921782035@nixpkgs.nixlore.dev>
In-Reply-To: <138204@nixpkgs.nixlore.dev>
References: <138204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138204#issuecomment-921782035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138204-to-release-21.05 origin/release-21.05
cd .worktree/backport-138204-to-release-21.05
git checkout -b backport-138204-to-release-21.05
ancref=$(git merge-base c54a79367051b9760cf4081c737d2a6dc03231a2 b4aa864e020736979e49267657885f8925b62191)
git cherry-pick -x $ancref..b4aa864e020736979e49267657885f8925b62191
```
