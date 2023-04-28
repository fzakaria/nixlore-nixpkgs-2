From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: serve the status page on localhost servers
Date: Fri, 28 Apr 2023 08:53:15 +0000
Message-ID: <228669.c1527214570@nixpkgs.nixlore.dev>
In-Reply-To: <228669@nixpkgs.nixlore.dev>
References: <228669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228669#issuecomment-1527214570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-228669-to-release-22.11 origin/release-22.11
cd .worktree/backport-228669-to-release-22.11
git checkout -b backport-228669-to-release-22.11
ancref=$(git merge-base 83fa5fd85c810642bae96104171aaf48f3ee73f7 2086b377cfb5565f443c0a47e224cecbdaafad98)
git cherry-pick -x $ancref..2086b377cfb5565f443c0a47e224cecbdaafad98
```
