From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.39.1 -> 1.40.0
Date: Sat, 15 Jul 2023 11:06:59 +0000
Message-ID: <238073.c1636737021@nixpkgs.nixlore.dev>
In-Reply-To: <238073@nixpkgs.nixlore.dev>
References: <238073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238073#issuecomment-1636737021
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238073-to-release-23.05 origin/release-23.05
cd .worktree/backport-238073-to-release-23.05
git checkout -b backport-238073-to-release-23.05
ancref=$(git merge-base d403dd77cedc41b31bfe99564c08fdcfddcc05aa 701679e94e40ab4c3e08c4246e4ec9ee173e0e7a)
git cherry-pick -x $ancref..701679e94e40ab4c3e08c4246e4ec9ee173e0e7a
```
