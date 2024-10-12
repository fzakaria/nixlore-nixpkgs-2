From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: Darwin updates
Date: Sat, 12 Oct 2024 17:26:42 +0000
Message-ID: <257496.c2408634063@nixpkgs.nixlore.dev>
In-Reply-To: <257496@nixpkgs.nixlore.dev>
References: <257496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257496#issuecomment-2408634063
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-257496-to-release-24.05 origin/release-24.05
cd .worktree/backport-257496-to-release-24.05
git switch --create backport-257496-to-release-24.05
git cherry-pick -x b615684e4277397199dbcc0b324b213b6de680e2 0f1de953ff174af5e93aaff8e1733f4b6228a70e 7db11673e68cad001d06805c8212a5ef104622d7 2d9823a00643b20678da5b9fee421142f48d6d1a c64011bbf2cabb4c6ea4ef95bdc03311cfa47d79
```
