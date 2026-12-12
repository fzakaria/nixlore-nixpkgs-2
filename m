From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove Technical27
Date: Sat, 12 Dec 2026 19:02:46 +0000
Message-ID: <598190.c7657950209@nixpkgs.nixlore.dev>
In-Reply-To: <598190@nixpkgs.nixlore.dev>
References: <598190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598190#issuecomment-7657950209
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-598190-to-release-26.05 origin/release-26.05
cd .worktree/backport-598190-to-release-26.05
git switch --create backport-598190-to-release-26.05
git cherry-pick -x 7521e98b22dd63bc418130e807cfaa4c426dcb8d
```
