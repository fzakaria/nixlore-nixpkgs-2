From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename Holiu0618 -> Holiu618
Date: Sat, 12 Dec 2026 19:10:03 +0000
Message-ID: <539567.c7658059921@nixpkgs.nixlore.dev>
In-Reply-To: <539567@nixpkgs.nixlore.dev>
References: <539567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539567#issuecomment-7658059921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539567-to-release-26.05 origin/release-26.05
cd .worktree/backport-539567-to-release-26.05
git switch --create backport-539567-to-release-26.05
git cherry-pick -x 2f097cc5ccac6209de674aff467e10be47c7cf42
```
