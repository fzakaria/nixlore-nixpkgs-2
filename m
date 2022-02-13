From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.5.1 -> 2.5.2
Date: Sun, 13 Feb 2022 02:20:45 +0000
Message-ID: <159593.c1037681685@nixpkgs.nixlore.dev>
In-Reply-To: <159593@nixpkgs.nixlore.dev>
References: <159593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159593#issuecomment-1037681685
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159593-to-release-21.11 origin/release-21.11
cd .worktree/backport-159593-to-release-21.11
git checkout -b backport-159593-to-release-21.11
ancref=$(git merge-base 21c90df5e804cb81e1f274fdd8c52f2eb3be68f1 db885e4c25e0ad5f4b543c3139a526e78ae5097c)
git cherry-pick -x $ancref..db885e4c25e0ad5f4b543c3139a526e78ae5097c
```
