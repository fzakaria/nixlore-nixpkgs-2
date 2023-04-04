From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: 2.7.7 -> 2.7.8, 3.0.5 -> 3.0.6, 3.1.3 -> 3.1.4, 3.2.1 -> 3.2.2
Date: Tue, 04 Apr 2023 12:32:09 +0000
Message-ID: <223916.c1495892857@nixpkgs.nixlore.dev>
In-Reply-To: <223916@nixpkgs.nixlore.dev>
References: <223916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223916#issuecomment-1495892857
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-223916-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-223916-to-staging-22.11
git checkout -b backport-223916-to-staging-22.11
ancref=$(git merge-base 2bc59786e9fc111b05e2c7b3cb30fb5b2a22ca09 3f2cadf4ea0c6233dd945fde0dddeb2cd17a4c2f)
git cherry-pick -x $ancref..3f2cadf4ea0c6233dd945fde0dddeb2cd17a4c2f
```
