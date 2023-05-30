From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Tue, 30 May 2023 12:29:47 +0000
Message-ID: <184586.c1568349704@nixpkgs.nixlore.dev>
In-Reply-To: <184586@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#issuecomment-1568349704
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-184586-to-release-23.05 origin/release-23.05
cd .worktree/backport-184586-to-release-23.05
git checkout -b backport-184586-to-release-23.05
ancref=$(git merge-base 8bf5fb47708dfaacce0d18132e90d56d646847c1 e11ce3e4a45ea58c26a0db94340f2d2948f78cb4)
git cherry-pick -x $ancref..e11ce3e4a45ea58c26a0db94340f2d2948f78cb4
```
