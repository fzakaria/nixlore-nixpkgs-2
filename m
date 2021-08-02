From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] captive-browser: 2019-04-16 -> 2021-08-01
Date: Mon, 02 Aug 2021 18:20:38 +0000
Message-ID: <132353.c891235807@nixpkgs.nixlore.dev>
In-Reply-To: <132353@nixpkgs.nixlore.dev>
References: <132353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132353#issuecomment-891235807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132353-to-release-21.05 origin/release-21.05
cd .worktree/backport-132353-to-release-21.05
git checkout -b backport-132353-to-release-21.05
ancref=$(git merge-base 151c2f5a20c8d03a168242af18225f46786ef7c1 bee0468d7ba37fffc19d509eaffdd49bf30ed9e1)
git cherry-pick -x $ancref..bee0468d7ba37fffc19d509eaffdd49bf30ed9e1
```
