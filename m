From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pash: remove
Date: Sat, 16 Sep 2023 02:56:25 +0000
Message-ID: <255380.c1722115096@nixpkgs.nixlore.dev>
In-Reply-To: <255380@nixpkgs.nixlore.dev>
References: <255380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255380#issuecomment-1722115096
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255380-to-release-23.05 origin/release-23.05
cd .worktree/backport-255380-to-release-23.05
git checkout -b backport-255380-to-release-23.05
ancref=$(git merge-base 48c5ac5ce0a143aeec468db6a27c25e4a9de52a3 f57fd0c06bdf764975e652e66483ade70fa1a8f5)
git cherry-pick -x $ancref..f57fd0c06bdf764975e652e66483ade70fa1a8f5
```
