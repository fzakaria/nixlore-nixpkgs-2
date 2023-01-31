From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.8.15 -> 0.8.16
Date: Tue, 31 Jan 2023 19:01:06 +0000
Message-ID: <210367.c1410911015@nixpkgs.nixlore.dev>
In-Reply-To: <210367@nixpkgs.nixlore.dev>
References: <210367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210367#issuecomment-1410911015
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210367-to-release-22.11 origin/release-22.11
cd .worktree/backport-210367-to-release-22.11
git checkout -b backport-210367-to-release-22.11
ancref=$(git merge-base 832bdf74072489b8da042f9769a0a2fac9b579c7 63f96b8e028fa93e63722a41e13d8d35b059a388)
git cherry-pick -x $ancref..63f96b8e028fa93e63722a41e13d8d35b059a388
```
