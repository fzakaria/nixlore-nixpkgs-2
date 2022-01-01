From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.6.0 -> 1.6.1
Date: Sat, 01 Jan 2022 13:54:57 +0000
Message-ID: <153030.c1003562228@nixpkgs.nixlore.dev>
In-Reply-To: <153030@nixpkgs.nixlore.dev>
References: <153030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153030#issuecomment-1003562228
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153030-to-release-21.11 origin/release-21.11
cd .worktree/backport-153030-to-release-21.11
git checkout -b backport-153030-to-release-21.11
ancref=$(git merge-base 50490815dc7c68d1e2049768549991791d66e921 a5d3e45d00f7c943e8412a537f9517ad988e5639)
git cherry-pick -x $ancref..a5d3e45d00f7c943e8412a537f9517ad988e5639
```
