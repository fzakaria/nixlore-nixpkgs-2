From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.36.1 -> 0.37.2
Date: Sat, 19 Feb 2022 10:40:44 +0000
Message-ID: <159634.c1045988156@nixpkgs.nixlore.dev>
In-Reply-To: <159634@nixpkgs.nixlore.dev>
References: <159634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159634#issuecomment-1045988156
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159634-to-release-21.11 origin/release-21.11
cd .worktree/backport-159634-to-release-21.11
git checkout -b backport-159634-to-release-21.11
ancref=$(git merge-base af6cca4700eeb62da3a8e7662a723f9c44a259de b44a18f6e885094d627828565c32743d725c6e77)
git cherry-pick -x $ancref..b44a18f6e885094d627828565c32743d725c6e77
```
