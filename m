From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.8.4 -> 14.9.1
Date: Mon, 28 Mar 2022 09:17:07 +0000
Message-ID: <165309.c1080397785@nixpkgs.nixlore.dev>
In-Reply-To: <165309@nixpkgs.nixlore.dev>
References: <165309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165309#issuecomment-1080397785
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165309-to-release-21.11 origin/release-21.11
cd .worktree/backport-165309-to-release-21.11
git checkout -b backport-165309-to-release-21.11
ancref=$(git merge-base 05124c72a9cd59152da705f80f39e73737613bc8 fe1098385788d109102b18e740c4e13d34a36c9f)
git cherry-pick -x $ancref..fe1098385788d109102b18e740c4e13d34a36c9f
```
