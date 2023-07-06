From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.1.2 -> 4.1.3
Date: Thu, 06 Jul 2023 13:43:33 +0000
Message-ID: <241924.c1623707542@nixpkgs.nixlore.dev>
In-Reply-To: <241924@nixpkgs.nixlore.dev>
References: <241924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241924#issuecomment-1623707542
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241924-to-release-23.05 origin/release-23.05
cd .worktree/backport-241924-to-release-23.05
git checkout -b backport-241924-to-release-23.05
ancref=$(git merge-base 6a66e7b3648f5478535f1ad03eb68ee7cf7c11b0 db15bc807130925688f0c2c3b78fddabf3a8a9bd)
git cherry-pick -x $ancref..db15bc807130925688f0c2c3b78fddabf3a8a9bd
```
