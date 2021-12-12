From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifi6: 6.5.53 -> 6.5.54, nixos/unifi: Apply log4j2 mitigation
Date: Sun, 12 Dec 2021 13:14:53 +0000
Message-ID: <150329.c991896467@nixpkgs.nixlore.dev>
In-Reply-To: <150329@nixpkgs.nixlore.dev>
References: <150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150329#issuecomment-991896467
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150329-to-release-21.11 origin/release-21.11
cd .worktree/backport-150329-to-release-21.11
git checkout -b backport-150329-to-release-21.11
ancref=$(git merge-base 290ab1ac45f92825613c5f24cc4896dd6524b748 e992604bf0b4afb4c3e8ccad04d6ea69bba49681)
git cherry-pick -x $ancref..e992604bf0b4afb4c3e8ccad04d6ea69bba49681
```
