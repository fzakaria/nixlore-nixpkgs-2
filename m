From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.5.8 -> 10.5.10
Date: Thu, 04 Nov 2021 22:04:21 +0000
Message-ID: <142987.c961468115@nixpkgs.nixlore.dev>
In-Reply-To: <142987@nixpkgs.nixlore.dev>
References: <142987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142987#issuecomment-961468115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142987-to-release-21.05 origin/release-21.05
cd .worktree/backport-142987-to-release-21.05
git checkout -b backport-142987-to-release-21.05
ancref=$(git merge-base d5986177b89d2e71d89307897c8a1af002280271 30a9e56295a987b5a498d21482d6e64aaea7b542)
git cherry-pick -x $ancref..30a9e56295a987b5a498d21482d6e64aaea7b542
```
