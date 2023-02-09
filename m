From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.67.1 -> 0.67.2
Date: Thu, 09 Feb 2023 16:59:43 +0000
Message-ID: <211251.c1424515508@nixpkgs.nixlore.dev>
In-Reply-To: <211251@nixpkgs.nixlore.dev>
References: <211251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211251#issuecomment-1424515508
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211251-to-release-22.11 origin/release-22.11
cd .worktree/backport-211251-to-release-22.11
git checkout -b backport-211251-to-release-22.11
ancref=$(git merge-base fcc8ff7cc271c9652623dae2a9fcd1ba49232b57 354cff2a4f774e53fdc5ce9876c7b24e963bb803)
git cherry-pick -x $ancref..354cff2a4f774e53fdc5ce9876c7b24e963bb803
```
