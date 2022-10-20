From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nose: fix cross-compiling
Date: Thu, 20 Oct 2022 05:26:57 +0000
Message-ID: <189601.c1284955775@nixpkgs.nixlore.dev>
In-Reply-To: <189601@nixpkgs.nixlore.dev>
References: <189601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189601#issuecomment-1284955775
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-189601-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-189601-to-staging-22.05
git checkout -b backport-189601-to-staging-22.05
ancref=$(git merge-base 556884e3659bf284a6c223f005af0cb5e0095067 27ff1af1cbf21eb4e24f6d4ac3598bb3c986ba45)
git cherry-pick -x $ancref..27ff1af1cbf21eb4e24f6d4ac3598bb3c986ba45
```
