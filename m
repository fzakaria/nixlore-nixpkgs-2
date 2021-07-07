From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.5.2 -> 4.5.4
Date: Wed, 07 Jul 2021 10:33:02 +0000
Message-ID: <129510.c875491951@nixpkgs.nixlore.dev>
In-Reply-To: <129510@nixpkgs.nixlore.dev>
References: <129510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129510#issuecomment-875491951
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129510-to-release-21.05 origin/release-21.05
cd .worktree/backport-129510-to-release-21.05
git checkout -b backport-129510-to-release-21.05
ancref=$(git merge-base 91887fed8dd3e8450329280c4efc4682225d4c7c 90f9b704238409decdbfcddc015889d4bb6f386f)
git cherry-pick -x $ancref..90f9b704238409decdbfcddc015889d4bb6f386f
```
