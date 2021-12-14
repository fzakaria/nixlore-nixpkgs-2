From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.14 -> 3.3.15
Date: Tue, 14 Dec 2021 20:17:05 +0000
Message-ID: <150511.c993946071@nixpkgs.nixlore.dev>
In-Reply-To: <150511@nixpkgs.nixlore.dev>
References: <150511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150511#issuecomment-993946071
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150511-to-release-21.11 origin/release-21.11
cd .worktree/backport-150511-to-release-21.11
git checkout -b backport-150511-to-release-21.11
ancref=$(git merge-base 5a32f24cd8c23594aa941f4dce1a5616fc624e0c 6dd67c31d2828ec8483c60fe54d8fc10af225fc8)
git cherry-pick -x $ancref..6dd67c31d2828ec8483c60fe54d8fc10af225fc8
```
