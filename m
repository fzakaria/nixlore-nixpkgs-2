From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr: 8.1 -> 8.2.2
Date: Mon, 16 May 2022 02:07:24 +0000
Message-ID: <173149.c1127139974@nixpkgs.nixlore.dev>
In-Reply-To: <173149@nixpkgs.nixlore.dev>
References: <173149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173149#issuecomment-1127139974
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173149-to-release-21.11 origin/release-21.11
cd .worktree/backport-173149-to-release-21.11
git checkout -b backport-173149-to-release-21.11
ancref=$(git merge-base d595d207baa598ca62a2da003a96510529fec9e4 bd253b46fa7db40f1b858332e3c5d2ffd00ec83b)
git cherry-pick -x $ancref..bd253b46fa7db40f1b858332e3c5d2ffd00ec83b
```
