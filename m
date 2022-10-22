From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add support for aarch64-darwin
Date: Sat, 22 Oct 2022 10:47:38 +0000
Message-ID: <196930.c1287758689@nixpkgs.nixlore.dev>
In-Reply-To: <196930@nixpkgs.nixlore.dev>
References: <196930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196930#issuecomment-1287758689
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196930-to-release-22.05 origin/release-22.05
cd .worktree/backport-196930-to-release-22.05
git checkout -b backport-196930-to-release-22.05
ancref=$(git merge-base d473597e332a0bf83f826192684dad128ced147f e69d148812feb8ea6188d84d343ac02bdabb0424)
git cherry-pick -x $ancref..e69d148812feb8ea6188d84d343ac02bdabb0424
```
