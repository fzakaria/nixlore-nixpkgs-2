From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-rt: Fix incorrect ordering of kernel version numbers when determining latest version
Date: Sat, 26 Feb 2022 03:38:36 +0000
Message-ID: <161287.c1051550841@nixpkgs.nixlore.dev>
In-Reply-To: <161287@nixpkgs.nixlore.dev>
References: <161287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161287#issuecomment-1051550841
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161287-to-release-21.11 origin/release-21.11
cd .worktree/backport-161287-to-release-21.11
git checkout -b backport-161287-to-release-21.11
ancref=$(git merge-base c1ac8780009203473a119476b95dc25541e17878 acf78131f7eecda95bc426b781835b644db42233)
git cherry-pick -x $ancref..acf78131f7eecda95bc426b781835b644db42233
```
