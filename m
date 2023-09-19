From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.92 -> 0.93
Date: Tue, 19 Sep 2023 20:29:11 +0000
Message-ID: <256122.c1726423654@nixpkgs.nixlore.dev>
In-Reply-To: <256122@nixpkgs.nixlore.dev>
References: <256122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256122#issuecomment-1726423654
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256122-to-release-23.05 origin/release-23.05
cd .worktree/backport-256122-to-release-23.05
git checkout -b backport-256122-to-release-23.05
ancref=$(git merge-base 9927c1108ce5c3e6c26800c49bd44d35da735bde b8cd66faac6de1e2b6f17592ff95929ea743a406)
git cherry-pick -x $ancref..b8cd66faac6de1e2b6f17592ff95929ea743a406
```
