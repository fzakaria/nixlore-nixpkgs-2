From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: unstable-2023-01-03 -> 0.1.3
Date: Tue, 10 Jan 2023 18:16:17 +0000
Message-ID: <210054.c1377663829@nixpkgs.nixlore.dev>
In-Reply-To: <210054@nixpkgs.nixlore.dev>
References: <210054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210054#issuecomment-1377663829
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210054-to-release-22.11 origin/release-22.11
cd .worktree/backport-210054-to-release-22.11
git checkout -b backport-210054-to-release-22.11
ancref=$(git merge-base 45affef7153cfd0962fe24218c6215e144ac087c 428bf8fa445433e955264b8b44d84e86f6cc6ba8)
git cherry-pick -x $ancref..428bf8fa445433e955264b8b44d84e86f6cc6ba8
```
