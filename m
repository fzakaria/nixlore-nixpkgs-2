From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 16.2.1 -> 16.3.0
Date: Mon, 21 Aug 2023 19:51:56 +0000
Message-ID: <250521.c1686947793@nixpkgs.nixlore.dev>
In-Reply-To: <250521@nixpkgs.nixlore.dev>
References: <250521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250521#issuecomment-1686947793
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250521-to-release-23.05 origin/release-23.05
cd .worktree/backport-250521-to-release-23.05
git checkout -b backport-250521-to-release-23.05
ancref=$(git merge-base 77a8398ca68703565ec5e7e5dca3cc0f8e601527 fa6048027942e87ce8ddccc0e64d8e31dfe4f200)
git cherry-pick -x $ancref..fa6048027942e87ce8ddccc0e64d8e31dfe4f200
```
