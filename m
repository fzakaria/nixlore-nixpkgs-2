From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua5_{2,4}: add patch for CVE-2022-28805
Date: Tue, 31 May 2022 09:08:52 +0000
Message-ID: <174094.c1141875244@nixpkgs.nixlore.dev>
In-Reply-To: <174094@nixpkgs.nixlore.dev>
References: <174094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174094#issuecomment-1141875244
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-174094-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-174094-to-staging-21.11
git checkout -b backport-174094-to-staging-21.11
ancref=$(git merge-base 549e4afeaa8b5fad9728bc0043e97e46149a7093 5a7d0b6b34e1414c7fe1e9ddd4c8407e03510bff)
git cherry-pick -x $ancref..5a7d0b6b34e1414c7fe1e9ddd4c8407e03510bff
```
