From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Mon, 05 Aug 2024 14:04:18 +0000
Message-ID: <253260.c2269161522@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#issuecomment-2269161522
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-253260-to-release-24.05 origin/release-24.05
cd .worktree/backport-253260-to-release-24.05
git switch --create backport-253260-to-release-24.05
git cherry-pick -x a68b81c429734e19699f4b7ca61beb986c24b151
```
