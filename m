From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] vim: 9.0.1403 -> 9.0.1441
Date: Thu, 06 Apr 2023 09:18:03 +0000
Message-ID: <224962.c1498747056@nixpkgs.nixlore.dev>
In-Reply-To: <224962@nixpkgs.nixlore.dev>
References: <224962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224962#issuecomment-1498747056
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-224962-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-224962-to-staging-22.11
git checkout -b backport-224962-to-staging-22.11
ancref=$(git merge-base 6e7ab02752449551a688afdb1acc9212b2ef1724 75f83bd1697ee73b3443c751fccf53b72c156d52)
git cherry-pick -x $ancref..75f83bd1697ee73b3443c751fccf53b72c156d52
```
