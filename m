From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.11 -> 2.0.12
Date: Wed, 01 Sep 2021 21:53:47 +0000
Message-ID: <136377.c910807176@nixpkgs.nixlore.dev>
In-Reply-To: <136377@nixpkgs.nixlore.dev>
References: <136377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136377#issuecomment-910807176
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136377-to-release-21.05 origin/release-21.05
cd .worktree/backport-136377-to-release-21.05
git checkout -b backport-136377-to-release-21.05
ancref=$(git merge-base 186df90343080df767ec28d73fd72a928b1841ce d4c75580c18c78bdf81810dc73aab76e10754190)
git cherry-pick -x $ancref..d4c75580c18c78bdf81810dc73aab76e10754190
```
