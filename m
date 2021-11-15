From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 3.0.6.1266 -> 3.0.6.1342
Date: Mon, 15 Nov 2021 10:27:38 +0000
Message-ID: <140329.c968748431@nixpkgs.nixlore.dev>
In-Reply-To: <140329@nixpkgs.nixlore.dev>
References: <140329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140329#issuecomment-968748431
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140329-to-release-21.05 origin/release-21.05
cd .worktree/backport-140329-to-release-21.05
git checkout -b backport-140329-to-release-21.05
ancref=$(git merge-base ae7916107ef2160eb4ae7b76c5b5f5a29d1158f0 e18f0df44bce45e39c3db7e0916b56e215ee273a)
git cherry-pick -x $ancref..e18f0df44bce45e39c3db7e0916b56e215ee273a
```
