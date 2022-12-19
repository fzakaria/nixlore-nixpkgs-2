From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal: add missing wayland lib as runtime dependency
Date: Mon, 19 Dec 2022 12:55:44 +0000
Message-ID: <206737.c1357623301@nixpkgs.nixlore.dev>
In-Reply-To: <206737@nixpkgs.nixlore.dev>
References: <206737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206737#issuecomment-1357623301
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206737-to-release-22.11 origin/release-22.11
cd .worktree/backport-206737-to-release-22.11
git checkout -b backport-206737-to-release-22.11
ancref=$(git merge-base 0cd235bc689c2ddc6304b1291b2ffa8bac4d76ee 639401568bbd77055af6e32e817cb880d2f28074)
git cherry-pick -x $ancref..639401568bbd77055af6e32e817cb880d2f28074
```
