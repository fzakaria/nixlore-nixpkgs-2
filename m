From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.20 -> 1.10.21
Date: Thu, 28 Jul 2022 09:14:16 +0000
Message-ID: <183248.c1197880738@nixpkgs.nixlore.dev>
In-Reply-To: <183248@nixpkgs.nixlore.dev>
References: <183248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183248#issuecomment-1197880738
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-183248-to-release-22.05 origin/release-22.05
cd .worktree/backport-183248-to-release-22.05
git checkout -b backport-183248-to-release-22.05
ancref=$(git merge-base 05217e5564ba9edc5ec474d6df7369c441a80ee4 0fb4fd7b4d15c30029ef2642d2701e49d01e49c2)
git cherry-pick -x $ancref..0fb4fd7b4d15c30029ef2642d2701e49d01e49c2
```
