From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: add missing dependency on 'strings'
Date: Sun, 24 Dec 2023 11:30:34 +0000
Message-ID: <257797.c1868495085@nixpkgs.nixlore.dev>
In-Reply-To: <257797@nixpkgs.nixlore.dev>
References: <257797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257797#issuecomment-1868495085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257797-to-release-23.05 origin/release-23.05
cd .worktree/backport-257797-to-release-23.05
git switch --create backport-257797-to-release-23.05
git cherry-pick -x 9faf5e1eadffb80bffd8b74ae969cf5c62abbb0c
```
