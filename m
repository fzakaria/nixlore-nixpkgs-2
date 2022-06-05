From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: 1.36.10 -> 1.36.15
Date: Sun, 05 Jun 2022 11:47:43 +0000
Message-ID: <173643.c1146789980@nixpkgs.nixlore.dev>
In-Reply-To: <173643@nixpkgs.nixlore.dev>
References: <173643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173643#issuecomment-1146789980
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173643-to-release-21.11 origin/release-21.11
cd .worktree/backport-173643-to-release-21.11
git checkout -b backport-173643-to-release-21.11
ancref=$(git merge-base 00e9d7ab7a184d23027ee994771904d69dcc7c07 1920be67a75a9067f1e86120e5551dc0a65fb9b7)
git cherry-pick -x $ancref..1920be67a75a9067f1e86120e5551dc0a65fb9b7
```
