From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-unwrapped: 91.3.2 -> 91.4.0
Date: Thu, 09 Dec 2021 11:25:35 +0000
Message-ID: <149506.c989764573@nixpkgs.nixlore.dev>
In-Reply-To: <149506@nixpkgs.nixlore.dev>
References: <149506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149506#issuecomment-989764573
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149506-to-release-21.05 origin/release-21.05
cd .worktree/backport-149506-to-release-21.05
git checkout -b backport-149506-to-release-21.05
ancref=$(git merge-base b641808b46ca4ba6557e21256815ad2dd7c7b794 901064350e08305b86129ecf7c84ad12e7fc137b)
git cherry-pick -x $ancref..901064350e08305b86129ecf7c84ad12e7fc137b
```
