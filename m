From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 3.3.0 -> 3.4.0, mbedtls_2: 2.28.2 -> 2.28.3
Date: Fri, 31 Mar 2023 23:34:57 +0000
Message-ID: <223612.c1492721469@nixpkgs.nixlore.dev>
In-Reply-To: <223612@nixpkgs.nixlore.dev>
References: <223612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223612#issuecomment-1492721469
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223612-to-release-22.11 origin/release-22.11
cd .worktree/backport-223612-to-release-22.11
git checkout -b backport-223612-to-release-22.11
ancref=$(git merge-base 080bafb870eca3656aa3f410826e2d5fcfeaca94 98139063d4f6d91e3d2429495d813bb3dd309849)
git cherry-pick -x $ancref..98139063d4f6d91e3d2429495d813bb3dd309849
```
