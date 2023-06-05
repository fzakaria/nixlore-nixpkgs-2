From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardboard: mark vulnerabilities
Date: Mon, 05 Jun 2023 17:42:09 +0000
Message-ID: <235963.c1577210602@nixpkgs.nixlore.dev>
In-Reply-To: <235963@nixpkgs.nixlore.dev>
References: <235963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235963#issuecomment-1577210602
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235963-to-release-22.11 origin/release-22.11
cd .worktree/backport-235963-to-release-22.11
git checkout -b backport-235963-to-release-22.11
ancref=$(git merge-base 87a0230e64d5100c972de1dec96996bc985a1ebe 320c39092f5b9e9e6fbee2e545d1e0fc8d014695)
git cherry-pick -x $ancref..320c39092f5b9e9e6fbee2e545d1e0fc8d014695
```
