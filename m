From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch packages away from electron_12
Date: Sat, 04 Dec 2021 14:18:14 +0000
Message-ID: <148182.c986035297@nixpkgs.nixlore.dev>
In-Reply-To: <148182@nixpkgs.nixlore.dev>
References: <148182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148182#issuecomment-986035297
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-148182-to-release-21.11 origin/release-21.11
cd .worktree/backport-148182-to-release-21.11
git checkout -b backport-148182-to-release-21.11
ancref=$(git merge-base 9c3c10731ea7723c65e5702a44a74aaecc6520ee 50d7facb9b15f61f67455925211dcfda9587e145)
git cherry-pick -x $ancref..50d7facb9b15f61f67455925211dcfda9587e145
```
