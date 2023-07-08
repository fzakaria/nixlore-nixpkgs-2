From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Sat, 08 Jul 2023 12:41:35 +0000
Message-ID: <237873.c1627231575@nixpkgs.nixlore.dev>
In-Reply-To: <237873@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#issuecomment-1627231575
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237873-to-release-23.05 origin/release-23.05
cd .worktree/backport-237873-to-release-23.05
git checkout -b backport-237873-to-release-23.05
ancref=$(git merge-base f8dc6d000bdb41a51a16feb86b53352b5fc58f31 d4cab20b3a76fef4b9a487c37107df6351ebce33)
git cherry-pick -x $ancref..d4cab20b3a76fef4b9a487c37107df6351ebce33
```
