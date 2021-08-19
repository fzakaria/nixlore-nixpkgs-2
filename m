From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: move flaky patch URLs to local files.
Date: Thu, 19 Aug 2021 07:52:52 +0000
Message-ID: <134714.c901691765@nixpkgs.nixlore.dev>
In-Reply-To: <134714@nixpkgs.nixlore.dev>
References: <134714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134714#issuecomment-901691765
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-134714-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-134714-to-staging-21.05
git checkout -b backport-134714-to-staging-21.05
ancref=$(git merge-base 17070fb8a8c17143211213dbb05c0cb704c9b377 457c8a7f5b20791384b17c348c36b3f235b74927)
git cherry-pick -x $ancref..457c8a7f5b20791384b17c348c36b3f235b74927
```
