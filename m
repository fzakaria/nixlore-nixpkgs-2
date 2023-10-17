From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: also inherit bantime
Date: Tue, 17 Oct 2023 06:41:33 +0000
Message-ID: <244688.c1765765657@nixpkgs.nixlore.dev>
In-Reply-To: <244688@nixpkgs.nixlore.dev>
References: <244688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244688#issuecomment-1765765657
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244688-to-release-23.05 origin/release-23.05
cd .worktree/backport-244688-to-release-23.05
git checkout -b backport-244688-to-release-23.05
ancref=$(git merge-base b6e5966ebddce94bbbc1101a468160e9bce68135 28a081c7364a17a0f2a8b6554a7b06f1eab3bc4b)
git cherry-pick -x $ancref..28a081c7364a17a0f2a8b6554a7b06f1eab3bc4b
```
