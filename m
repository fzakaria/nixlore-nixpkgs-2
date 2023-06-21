From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 14:08:04 +0000
Message-ID: <232963.c1600906476@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1600906476
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-232963-to-release-23.05 origin/release-23.05
cd .worktree/backport-232963-to-release-23.05
git checkout -b backport-232963-to-release-23.05
ancref=$(git merge-base 68c1807f3c523788b5ce58879ec67ed9c43022d6 2257ccd54463d051611862d6a82753238eff22fd)
git cherry-pick -x $ancref..2257ccd54463d051611862d6a82753238eff22fd
```
