From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.4.24 -> 7.4.25, 8.0.11 -> 8.0.12, fix CVE-2021-21703
Date: Tue, 26 Oct 2021 14:37:27 +0000
Message-ID: <142897.c952006994@nixpkgs.nixlore.dev>
In-Reply-To: <142897@nixpkgs.nixlore.dev>
References: <142897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142897#issuecomment-952006994
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142897-to-release-21.05 origin/release-21.05
cd .worktree/backport-142897-to-release-21.05
git checkout -b backport-142897-to-release-21.05
ancref=$(git merge-base 4411b9b42cadaa0779050ab3e28a7651ecb3bbc2 ab5c10c42a95de2192f270ea13ba05e149e8cead)
git cherry-pick -x $ancref..ab5c10c42a95de2192f270ea13ba05e149e8cead
```
