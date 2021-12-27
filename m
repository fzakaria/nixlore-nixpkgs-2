From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.8.0.beta9 -> 2.8.0.beta10; update plugins
Date: Mon, 27 Dec 2021 22:04:39 +0000
Message-ID: <151650.c1001776862@nixpkgs.nixlore.dev>
In-Reply-To: <151650@nixpkgs.nixlore.dev>
References: <151650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151650#issuecomment-1001776862
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151650-to-release-21.05 origin/release-21.05
cd .worktree/backport-151650-to-release-21.05
git checkout -b backport-151650-to-release-21.05
ancref=$(git merge-base 41513de1fd8947ef9ad6af465a20b564dc84b6f0 ae77e2fb78dcb3d1545fd0c3437d5bcafe310839)
git cherry-pick -x $ancref..ae77e2fb78dcb3d1545fd0c3437d5bcafe310839
```
