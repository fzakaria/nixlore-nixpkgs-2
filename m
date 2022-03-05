From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: improve wording in "Options Types" and "Option Declarations"
Date: Sat, 05 Mar 2022 13:55:52 +0000
Message-ID: <162814.c1059769438@nixpkgs.nixlore.dev>
In-Reply-To: <162814@nixpkgs.nixlore.dev>
References: <162814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162814#issuecomment-1059769438
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162814-to-release-21.11 origin/release-21.11
cd .worktree/backport-162814-to-release-21.11
git checkout -b backport-162814-to-release-21.11
ancref=$(git merge-base d5e185418dbeee4f5fdeebb6ca03ca93078bbf70 4f9732ea04ea010074026ce714fd544a9a34e073)
git cherry-pick -x $ancref..4f9732ea04ea010074026ce714fd544a9a34e073
```
