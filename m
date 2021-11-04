From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-jam: 4.6.6 -> 4.7.0
Date: Thu, 04 Nov 2021 16:59:41 +0000
Message-ID: <143142.c961236669@nixpkgs.nixlore.dev>
In-Reply-To: <143142@nixpkgs.nixlore.dev>
References: <143142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143142#issuecomment-961236669
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143142-to-release-21.05 origin/release-21.05
cd .worktree/backport-143142-to-release-21.05
git checkout -b backport-143142-to-release-21.05
ancref=$(git merge-base 51acb65b302551ac7993b437cc6863fe9fa8ae50 1c09a32d85120e74064e3a5873413c56357f2b79)
git cherry-pick -x $ancref..1c09a32d85120e74064e3a5873413c56357f2b79
```
