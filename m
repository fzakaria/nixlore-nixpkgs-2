From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datadog fix python integration
Date: Tue, 30 Aug 2022 11:36:56 +0000
Message-ID: <185805.c1231544321@nixpkgs.nixlore.dev>
In-Reply-To: <185805@nixpkgs.nixlore.dev>
References: <185805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185805#issuecomment-1231544321
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185805-to-release-22.05 origin/release-22.05
cd .worktree/backport-185805-to-release-22.05
git checkout -b backport-185805-to-release-22.05
ancref=$(git merge-base 7e5ce549220729d6a3ebe08c5a6a0325be7a8641 fab8a905ab871c3c054e2ff9951de7a96160f0d0)
git cherry-pick -x $ancref..fab8a905ab871c3c054e2ff9951de7a96160f0d0
```
