From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 9.2.0 -> 9.3.0
Date: Mon, 28 Nov 2022 04:28:26 +0000
Message-ID: <200858.c1328524544@nixpkgs.nixlore.dev>
In-Reply-To: <200858@nixpkgs.nixlore.dev>
References: <200858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200858#issuecomment-1328524544
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-200858-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-200858-to-staging-22.05
git checkout -b backport-200858-to-staging-22.05
ancref=$(git merge-base 722f7cc222187650ff2fe16cb461d701ab2e932f 9105610435a02a0204956ecb5feb80980b7c37be)
git cherry-pick -x $ancref..9105610435a02a0204956ecb5feb80980b7c37be
```
