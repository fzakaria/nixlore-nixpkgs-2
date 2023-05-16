From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.4-rc1 -> 6.4-rc2
Date: Tue, 16 May 2023 16:05:20 +0000
Message-ID: <232021.c1549959565@nixpkgs.nixlore.dev>
In-Reply-To: <232021@nixpkgs.nixlore.dev>
References: <232021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232021#issuecomment-1549959565
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-232021-to-release-22.11 origin/release-22.11
cd .worktree/backport-232021-to-release-22.11
git checkout -b backport-232021-to-release-22.11
ancref=$(git merge-base bc053c32fcee4aeda68b9168085b79fc57c126e3 7a6fb1e2e259a7dc8b7279f665b913b20c2197a7)
git cherry-pick -x $ancref..7a6fb1e2e259a7dc8b7279f665b913b20c2197a7
```
