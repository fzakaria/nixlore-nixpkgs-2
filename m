From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernel.kernels: update
Date: Wed, 11 Jan 2023 14:06:02 +0000
Message-ID: <209050.c1378803624@nixpkgs.nixlore.dev>
In-Reply-To: <209050@nixpkgs.nixlore.dev>
References: <209050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209050#issuecomment-1378803624
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209050-to-release-22.11 origin/release-22.11
cd .worktree/backport-209050-to-release-22.11
git checkout -b backport-209050-to-release-22.11
ancref=$(git merge-base 3ae8752abe3326e322df263c3f8972a1d7e40e67 2af7e9a30b92d38c8c7ecd487bdd7e041cbd918a)
git cherry-pick -x $ancref..2af7e9a30b92d38c8c7ecd487bdd7e041cbd918a
```
