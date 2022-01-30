From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.27 -> 5.7.37
Date: Sun, 30 Jan 2022 00:09:07 +0000
Message-ID: <157261.c1025012025@nixpkgs.nixlore.dev>
In-Reply-To: <157261@nixpkgs.nixlore.dev>
References: <157261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157261#issuecomment-1025012025
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157261-to-release-21.11 origin/release-21.11
cd .worktree/backport-157261-to-release-21.11
git checkout -b backport-157261-to-release-21.11
ancref=$(git merge-base c1d884944e08c8e9b49de6037394f0ac1847bf71 55561105fa2cf72a8d741114c9e3aa887cdd6502)
git cherry-pick -x $ancref..55561105fa2cf72a8d741114c9e3aa887cdd6502
```
