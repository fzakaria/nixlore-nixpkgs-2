From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-packages: updated at 2022-02-25
Date: Fri, 25 Feb 2022 20:48:56 +0000
Message-ID: <161871.c1051255148@nixpkgs.nixlore.dev>
In-Reply-To: <161871@nixpkgs.nixlore.dev>
References: <161871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161871#issuecomment-1051255148
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161871-to-release-21.11 origin/release-21.11
cd .worktree/backport-161871-to-release-21.11
git checkout -b backport-161871-to-release-21.11
ancref=$(git merge-base 6ca22f0c060803e8c9c3efc33fc65c44e8ba4543 270f7d21c7f19676b9b9d1c2b7a2833ba2a143f4)
git cherry-pick -x $ancref..270f7d21c7f19676b9b9d1c2b7a2833ba2a143f4
```
