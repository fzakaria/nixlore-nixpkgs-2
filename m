From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Fri, 03 Dec 2021 03:15:46 +0000
Message-ID: <143836.c985181061@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-985181061
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143836-to-release-21.05 origin/release-21.05
cd .worktree/backport-143836-to-release-21.05
git checkout -b backport-143836-to-release-21.05
ancref=$(git merge-base bea91ade47dbf9fdf137f463b370c634cea225ed b96fe51e0887b1699ec09e7a79e3102d68873aad)
git cherry-pick -x $ancref..b96fe51e0887b1699ec09e7a79e3102d68873aad
```
