From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmldoc: 1.9.15 -> 1.9.16
Date: Wed, 22 Jun 2022 16:40:13 +0000
Message-ID: <174007.c1163355657@nixpkgs.nixlore.dev>
In-Reply-To: <174007@nixpkgs.nixlore.dev>
References: <174007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174007#issuecomment-1163355657
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174007-to-release-21.11 origin/release-21.11
cd .worktree/backport-174007-to-release-21.11
git checkout -b backport-174007-to-release-21.11
ancref=$(git merge-base 3e7f627268fe561b8383a57d09deec1219c3db89 83602a5aba89105ba5b8d6cbf30c88e497d1e482)
git cherry-pick -x $ancref..83602a5aba89105ba5b8d6cbf30c88e497d1e482
```
