From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.5.4 -> 5.6.0
Date: Wed, 09 Feb 2022 21:11:48 +0000
Message-ID: <158811.c1034196459@nixpkgs.nixlore.dev>
In-Reply-To: <158811@nixpkgs.nixlore.dev>
References: <158811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158811#issuecomment-1034196459
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158811-to-release-21.11 origin/release-21.11
cd .worktree/backport-158811-to-release-21.11
git checkout -b backport-158811-to-release-21.11
ancref=$(git merge-base b2c910f59887bf65d1cea9cbe37d6c44a4793e61 90afb85ad3f18a3c912c0f84003aeee05e714566)
git cherry-pick -x $ancref..90afb85ad3f18a3c912c0f84003aeee05e714566
```
