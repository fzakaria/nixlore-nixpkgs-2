From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: 5.26.4 -> 5.26.4.1
Date: Wed, 30 Nov 2022 07:08:45 +0000
Message-ID: <203709.c1331727852@nixpkgs.nixlore.dev>
In-Reply-To: <203709@nixpkgs.nixlore.dev>
References: <203709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203709#issuecomment-1331727852
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203709-to-release-22.11 origin/release-22.11
cd .worktree/backport-203709-to-release-22.11
git checkout -b backport-203709-to-release-22.11
ancref=$(git merge-base 747ac32922fa1ed665641b6214965f8a454704f7 16f1d25e44baa62cb16f74ad9515122d293d25ea)
git cherry-pick -x $ancref..16f1d25e44baa62cb16f74ad9515122d293d25ea
```
