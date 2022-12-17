From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 3.2.1 -> 3.3.0, mbedtls_2: 2.28.1 -> 2.28.2
Date: Sat, 17 Dec 2022 09:24:48 +0000
Message-ID: <206139.c1356138129@nixpkgs.nixlore.dev>
In-Reply-To: <206139@nixpkgs.nixlore.dev>
References: <206139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206139#issuecomment-1356138129
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206139-to-release-22.11 origin/release-22.11
cd .worktree/backport-206139-to-release-22.11
git checkout -b backport-206139-to-release-22.11
ancref=$(git merge-base 8a7f98c0dfb110ad2d8d4b792c0ec521b3e47a07 110e3ce89a64aef456182ab4e2f60a75fd9c6390)
git cherry-pick -x $ancref..110e3ce89a64aef456182ab4e2f60a75fd9c6390
```
