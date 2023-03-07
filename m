From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cplay-ng: 5.1.0 -> 5.2.0
Date: Tue, 07 Mar 2023 13:18:38 +0000
Message-ID: <219961.c1458159279@nixpkgs.nixlore.dev>
In-Reply-To: <219961@nixpkgs.nixlore.dev>
References: <219961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219961#issuecomment-1458159279
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219961-to-release-22.11 origin/release-22.11
cd .worktree/backport-219961-to-release-22.11
git checkout -b backport-219961-to-release-22.11
ancref=$(git merge-base c62c05afba49bc8c685762aa6dddab6d6709dd2a dc45d4e5a7d69b364c7623637d168f97fd6cfa12)
git cherry-pick -x $ancref..dc45d4e5a7d69b364c7623637d168f97fd6cfa12
```
