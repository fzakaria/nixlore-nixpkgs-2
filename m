From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/fcitx: disable
Date: Fri, 17 Jun 2022 18:26:02 +0000
Message-ID: <178041.c1159131460@nixpkgs.nixlore.dev>
In-Reply-To: <178041@nixpkgs.nixlore.dev>
References: <178041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178041#issuecomment-1159131460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-178041-to-release-21.11 origin/release-21.11
cd .worktree/backport-178041-to-release-21.11
git checkout -b backport-178041-to-release-21.11
ancref=$(git merge-base 103a4c0ae46afa9cf008c30744175315ca38e9f9 7e2a357edbea07debf27703d713c900fc6e8654c)
git cherry-pick -x $ancref..7e2a357edbea07debf27703d713c900fc6e8654c
```
