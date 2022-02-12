From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-canary: 0.0.132 -> 0.0.133
Date: Sat, 12 Feb 2022 17:22:44 +0000
Message-ID: <159112.c1037327481@nixpkgs.nixlore.dev>
In-Reply-To: <159112@nixpkgs.nixlore.dev>
References: <159112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159112#issuecomment-1037327481
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159112-to-release-21.11 origin/release-21.11
cd .worktree/backport-159112-to-release-21.11
git checkout -b backport-159112-to-release-21.11
ancref=$(git merge-base 8f89db32523ac1a7105a8d439ff1cb8173a4c314 3e5aee615b7f34743064d4f5e7b592f80e4fe8f6)
git cherry-pick -x $ancref..3e5aee615b7f34743064d4f5e7b592f80e4fe8f6
```
