From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: 1.1.1q -> 1.1.1r
Date: Tue, 11 Oct 2022 21:42:33 +0000
Message-ID: <195539.c1275306166@nixpkgs.nixlore.dev>
In-Reply-To: <195539@nixpkgs.nixlore.dev>
References: <195539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195539#issuecomment-1275306166
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-195539-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-195539-to-staging-22.05
git checkout -b backport-195539-to-staging-22.05
ancref=$(git merge-base c3ddd95cf24639a6115c7756d78d9946e609e554 9247a6667c5e44bcd98f2f4415f0579bd0b1467a)
git cherry-pick -x $ancref..9247a6667c5e44bcd98f2f4415f0579bd0b1467a
```
