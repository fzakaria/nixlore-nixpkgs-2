From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 0.8.21 -> 0.9.2
Date: Tue, 29 Jun 2021 12:23:28 +0000
Message-ID: <128612.c870553947@nixpkgs.nixlore.dev>
In-Reply-To: <128612@nixpkgs.nixlore.dev>
References: <128612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128612#issuecomment-870553947
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128612-to-release-21.05 origin/release-21.05
cd .worktree/backport-128612-to-release-21.05
git checkout -b backport-128612-to-release-21.05
ancref=$(git merge-base e717ab438957ead3bd9860601b6fb19b9e2d08c3 a0fbb879d8d858ab9742a72601233c1eacea299e)
git cherry-pick -x $ancref..a0fbb879d8d858ab9742a72601233c1eacea299e
```
