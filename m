From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protonvpn-nm-lib: 3.10.0 -> 3.11.0
Date: Sat, 30 Jul 2022 19:34:26 +0000
Message-ID: <176817.c1200282288@nixpkgs.nixlore.dev>
In-Reply-To: <176817@nixpkgs.nixlore.dev>
References: <176817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176817#issuecomment-1200282288
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176817-to-release-22.05 origin/release-22.05
cd .worktree/backport-176817-to-release-22.05
git checkout -b backport-176817-to-release-22.05
ancref=$(git merge-base 3242a9cab41300ea5924e6e82c7a6fcdb37850d3 f5a14e169e305b9295e4c63b0dbc5d561e923649)
git cherry-pick -x $ancref..f5a14e169e305b9295e4c63b0dbc5d561e923649
```
