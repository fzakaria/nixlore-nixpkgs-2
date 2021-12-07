From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.3.0 -> 8.3.1
Date: Tue, 07 Dec 2021 19:13:53 +0000
Message-ID: <149417.c988197799@nixpkgs.nixlore.dev>
In-Reply-To: <149417@nixpkgs.nixlore.dev>
References: <149417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149417#issuecomment-988197799
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-149417-to-release-21.11 origin/release-21.11
cd .worktree/backport-149417-to-release-21.11
git checkout -b backport-149417-to-release-21.11
ancref=$(git merge-base 19057428f94082703e442e5476b9f827a856a321 b207a9d87d02aa04463fd0967a681b893ff406bf)
git cherry-pick -x $ancref..b207a9d87d02aa04463fd0967a681b893ff406bf
```
