From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix eval on non x86_64 systems
Date: Sat, 28 Oct 2023 13:55:04 +0000
Message-ID: <247204.c1783818992@nixpkgs.nixlore.dev>
In-Reply-To: <247204@nixpkgs.nixlore.dev>
References: <247204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247204#issuecomment-1783818992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247204-to-release-23.05 origin/release-23.05
cd .worktree/backport-247204-to-release-23.05
git checkout -b backport-247204-to-release-23.05
ancref=$(git merge-base 9a00a1f48cf4b1756958b3a8ed2df8662de8fea3 52a39dea62074a5d47001e86646f71dff78ffcad)
git cherry-pick -x $ancref..52a39dea62074a5d47001e86646f71dff78ffcad
```
