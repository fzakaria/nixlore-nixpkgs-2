From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Mon, 04 Dec 2023 08:10:04 +0000
Message-ID: <256675.c1838030871@nixpkgs.nixlore.dev>
In-Reply-To: <256675@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#issuecomment-1838030871
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256675-to-release-23.05 origin/release-23.05
cd .worktree/backport-256675-to-release-23.05
git switch --create backport-256675-to-release-23.05
git cherry-pick -x 23c7af2d23729cb87dc5e5b6b615c0d5ac0532d9 60fa50c058fc5939aa549a4daa50b9d0d9ee2899
```
