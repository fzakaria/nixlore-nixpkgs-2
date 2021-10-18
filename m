From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.32.1 -> 5.37.2
Date: Mon, 18 Oct 2021 20:55:23 +0000
Message-ID: <142097.c946157656@nixpkgs.nixlore.dev>
In-Reply-To: <142097@nixpkgs.nixlore.dev>
References: <142097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142097#issuecomment-946157656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142097-to-release-21.05 origin/release-21.05
cd .worktree/backport-142097-to-release-21.05
git checkout -b backport-142097-to-release-21.05
ancref=$(git merge-base 1e1d59dc743bde349b325198cb017c07568e61c7 d52cc3154acc997adcaa18b12899ba6f9d4673b9)
git cherry-pick -x $ancref..d52cc3154acc997adcaa18b12899ba6f9d4673b9
```
