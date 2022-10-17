From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Mon, 17 Oct 2022 15:20:05 +0000
Message-ID: <196406.c1281041866@nixpkgs.nixlore.dev>
In-Reply-To: <196406@nixpkgs.nixlore.dev>
References: <196406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196406#issuecomment-1281041866
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196406-to-release-22.05 origin/release-22.05
cd .worktree/backport-196406-to-release-22.05
git checkout -b backport-196406-to-release-22.05
ancref=$(git merge-base b3f561a7498602d8164a8149a71e68ad9df70892 43c3a9fdf60266e7cbf268bcc86d62c49d6c2ac0)
git cherry-pick -x $ancref..43c3a9fdf60266e7cbf268bcc86d62c49d6c2ac0
```
