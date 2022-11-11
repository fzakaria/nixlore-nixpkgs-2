From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: fix build
Date: Fri, 11 Nov 2022 17:57:28 +0000
Message-ID: <200728.c1312003415@nixpkgs.nixlore.dev>
In-Reply-To: <200728@nixpkgs.nixlore.dev>
References: <200728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200728#issuecomment-1312003415
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200728-to-release-22.05 origin/release-22.05
cd .worktree/backport-200728-to-release-22.05
git checkout -b backport-200728-to-release-22.05
ancref=$(git merge-base 0d382ce077c76764b4a7e2c70431bd9e8fbc2c92 4035b2a9ac742916cfd4fb84e46d67d140e37332)
git cherry-pick -x $ancref..4035b2a9ac742916cfd4fb84e46d67d140e37332
```
