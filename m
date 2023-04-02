From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Sun, 02 Apr 2023 20:23:44 +0000
Message-ID: <221075.c1493432158@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1493432158
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221075-to-release-22.11 origin/release-22.11
cd .worktree/backport-221075-to-release-22.11
git checkout -b backport-221075-to-release-22.11
ancref=$(git merge-base 31254120db53fe07d9f1f05fa8ff41af8feaac03 692c28ec10f0ddbf043d6c70720a62e7293d4833)
git cherry-pick -x $ancref..692c28ec10f0ddbf043d6c70720a62e7293d4833
```
