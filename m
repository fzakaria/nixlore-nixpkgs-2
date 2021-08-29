From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-keyboard: 3.0.7 -> 3.0.8
Date: Sun, 29 Aug 2021 22:55:44 +0000
Message-ID: <136108.c907890895@nixpkgs.nixlore.dev>
In-Reply-To: <136108@nixpkgs.nixlore.dev>
References: <136108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136108#issuecomment-907890895
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136108-to-release-21.05 origin/release-21.05
cd .worktree/backport-136108-to-release-21.05
git checkout -b backport-136108-to-release-21.05
ancref=$(git merge-base 6b369a4de7e6b5ed7d4519581de3bc3d7a3cd5be 2e6d563067c620d42c9d63911a637793698273eb)
git cherry-pick -x $ancref..2e6d563067c620d42c9d63911a637793698273eb
```
