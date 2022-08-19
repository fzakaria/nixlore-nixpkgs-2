From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: only apply fix for removed options on tt variant
Date: Fri, 19 Aug 2022 13:19:07 +0000
Message-ID: <186091.c1220671557@nixpkgs.nixlore.dev>
In-Reply-To: <186091@nixpkgs.nixlore.dev>
References: <186091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186091#issuecomment-1220671557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186091-to-release-22.05 origin/release-22.05
cd .worktree/backport-186091-to-release-22.05
git checkout -b backport-186091-to-release-22.05
ancref=$(git merge-base 5df6e8993ab8a1be8a882af9e6a98b2f15617fc7 f9047f4745ae02115b67e7b3becb9dfc92aac1b4)
git cherry-pick -x $ancref..f9047f4745ae02115b67e7b3becb9dfc92aac1b4
```
