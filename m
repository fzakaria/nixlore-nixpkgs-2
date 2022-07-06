From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Wed, 06 Jul 2022 17:20:49 +0000
Message-ID: <178667.c1176485030@nixpkgs.nixlore.dev>
In-Reply-To: <178667@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#issuecomment-1176485030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178667-to-release-22.05 origin/release-22.05
cd .worktree/backport-178667-to-release-22.05
git checkout -b backport-178667-to-release-22.05
ancref=$(git merge-base e6e2cd200f085b3a1ae5fa88714e4c01c49a52a7 2c7830806174a433e166796c1a89a87fb4d9acf2)
git cherry-pick -x $ancref..2c7830806174a433e166796c1a89a87fb4d9acf2
```
