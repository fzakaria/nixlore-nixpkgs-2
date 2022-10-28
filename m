From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310: 3.10.7 -> 3.10.8; python39: 3.9.14 -> 3.9.15
Date: Fri, 28 Oct 2022 08:23:28 +0000
Message-ID: <196020.c1294680820@nixpkgs.nixlore.dev>
In-Reply-To: <196020@nixpkgs.nixlore.dev>
References: <196020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196020#issuecomment-1294680820
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-196020-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-196020-to-staging-22.05
git checkout -b backport-196020-to-staging-22.05
ancref=$(git merge-base 00e5a5590993b2e766667d86ee7d7eaba003a363 997b80d632ad6d4c27e4093fac59e6cd3b7fd3c8)
git cherry-pick -x $ancref..997b80d632ad6d4c27e4093fac59e6cd3b7fd3c8
```
