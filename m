From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.375.1 -> 2.375.2
Date: Tue, 17 Jan 2023 00:06:39 +0000
Message-ID: <210240.c1384685421@nixpkgs.nixlore.dev>
In-Reply-To: <210240@nixpkgs.nixlore.dev>
References: <210240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210240#issuecomment-1384685421
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210240-to-release-22.11 origin/release-22.11
cd .worktree/backport-210240-to-release-22.11
git checkout -b backport-210240-to-release-22.11
ancref=$(git merge-base a33466f87ece61963b6d71c2fa1c8c51f35f23ad 487dff809ef831ce0edd9e1e0f9a46affef31c84)
git cherry-pick -x $ancref..487dff809ef831ce0edd9e1e0f9a46affef31c84
```
