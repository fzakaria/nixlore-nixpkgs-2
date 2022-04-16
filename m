From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 100.0.4896.88 -> 100.0.4896.127
Date: Sat, 16 Apr 2022 19:15:07 +0000
Message-ID: <168794.c1100736656@nixpkgs.nixlore.dev>
In-Reply-To: <168794@nixpkgs.nixlore.dev>
References: <168794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168794#issuecomment-1100736656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-168794-to-release-21.11 origin/release-21.11
cd .worktree/backport-168794-to-release-21.11
git checkout -b backport-168794-to-release-21.11
ancref=$(git merge-base 68a102a2e4fe87fddc70b14e661cfeee03c00f98 a6a25ec43d65f9dbf77ed52d28f582fb6ed03d68)
git cherry-pick -x $ancref..a6a25ec43d65f9dbf77ed52d28f582fb6ed03d68
```
