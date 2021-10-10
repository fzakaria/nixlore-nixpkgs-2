From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: handle mkdir(2)
Date: Sun, 10 Oct 2021 08:14:13 +0000
Message-ID: <140784.c939428570@nixpkgs.nixlore.dev>
In-Reply-To: <140784@nixpkgs.nixlore.dev>
References: <140784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140784#issuecomment-939428570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140784-to-release-21.05 origin/release-21.05
cd .worktree/backport-140784-to-release-21.05
git checkout -b backport-140784-to-release-21.05
ancref=$(git merge-base 5aedf6a013ce2d260e7062a496fec702d74adffa 864f96cd7fd732b9339494b2890ebe0685b43a7f)
git cherry-pick -x $ancref..864f96cd7fd732b9339494b2890ebe0685b43a7f
```
