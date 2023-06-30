From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 5.2 -> 5.3
Date: Fri, 30 Jun 2023 16:09:40 +0000
Message-ID: <240078.c1614875085@nixpkgs.nixlore.dev>
In-Reply-To: <240078@nixpkgs.nixlore.dev>
References: <240078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240078#issuecomment-1614875085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240078-to-release-23.05 origin/release-23.05
cd .worktree/backport-240078-to-release-23.05
git checkout -b backport-240078-to-release-23.05
ancref=$(git merge-base d0bccdf429d2b80814d82bcf2cc74148cd41195a 858374d7e3a9ba17375f6f0de8eb27a436d17e13)
git cherry-pick -x $ancref..858374d7e3a9ba17375f6f0de8eb27a436d17e13
```
