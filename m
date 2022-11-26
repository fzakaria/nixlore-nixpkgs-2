From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: fix hash
Date: Sat, 26 Nov 2022 08:33:51 +0000
Message-ID: <202890.c1328006131@nixpkgs.nixlore.dev>
In-Reply-To: <202890@nixpkgs.nixlore.dev>
References: <202890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202890#issuecomment-1328006131
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-202890-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-202890-to-staging-22.11
git checkout -b backport-202890-to-staging-22.11
ancref=$(git merge-base e5a45ed6d9e0bc769172346f03c30e76c6416033 a774e052e6c00a979ca5d7f525a39b861c9c6d3b)
git cherry-pick -x $ancref..a774e052e6c00a979ca5d7f525a39b861c9c6d3b
```
