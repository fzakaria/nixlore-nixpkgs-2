From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 106.0b5 -> 106.0b7
Date: Tue, 04 Oct 2022 19:39:07 +0000
Message-ID: <193909.c1267492683@nixpkgs.nixlore.dev>
In-Reply-To: <193909@nixpkgs.nixlore.dev>
References: <193909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193909#issuecomment-1267492683
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193909-to-release-22.05 origin/release-22.05
cd .worktree/backport-193909-to-release-22.05
git checkout -b backport-193909-to-release-22.05
ancref=$(git merge-base e1e3b48edfcd375c1b98b4db3c4d0f49c1d99332 f33230dc4c0a51a8ffa10cb11ae614e9c1e82145)
git cherry-pick -x $ancref..f33230dc4c0a51a8ffa10cb11ae614e9c1e82145
```
