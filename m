From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_24-bin: init, electron_23-bin: 23.1.1 -> 23.2.4, electron_22-bin: 22.1.0 -> 22.3.6
Date: Wed, 17 May 2023 18:58:10 +0000
Message-ID: <226271.c1551904207@nixpkgs.nixlore.dev>
In-Reply-To: <226271@nixpkgs.nixlore.dev>
References: <226271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226271#issuecomment-1551904207
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-226271-to-release-22.11 origin/release-22.11
cd .worktree/backport-226271-to-release-22.11
git checkout -b backport-226271-to-release-22.11
ancref=$(git merge-base 29176972b4be60f7d3eb3101f696c99f2e6ada57 3b70ab02668f6bde6b2d033847c1acae207bd345)
git cherry-pick -x $ancref..3b70ab02668f6bde6b2d033847c1acae207bd345
```
