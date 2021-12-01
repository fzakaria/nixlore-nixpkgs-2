From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: Do not hack around collisions with nix 2.4
Date: Wed, 01 Dec 2021 08:02:54 +0000
Message-ID: <146030.c983385015@nixpkgs.nixlore.dev>
In-Reply-To: <146030@nixpkgs.nixlore.dev>
References: <146030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146030#issuecomment-983385015
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-146030-to-release-21.11 origin/release-21.11
cd .worktree/backport-146030-to-release-21.11
git checkout -b backport-146030-to-release-21.11
ancref=$(git merge-base cbf234b34b3471454da96e7f6b5f012647160bc4 8a37d710fd73e17dde79012a641a85b33dfa98eb)
git cherry-pick -x $ancref..8a37d710fd73e17dde79012a641a85b33dfa98eb
```
