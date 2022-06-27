From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.11p1 -> 1.9.11p3
Date: Mon, 27 Jun 2022 20:32:44 +0000
Message-ID: <179261.c1167857259@nixpkgs.nixlore.dev>
In-Reply-To: <179261@nixpkgs.nixlore.dev>
References: <179261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179261#issuecomment-1167857259
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179261-to-release-22.05 origin/release-22.05
cd .worktree/backport-179261-to-release-22.05
git checkout -b backport-179261-to-release-22.05
ancref=$(git merge-base 251f166d7ebb30bbd40461385f4fc39701a05333 1349b184baee960fa36b82ab8f5dc585881f3963)
git cherry-pick -x $ancref..1349b184baee960fa36b82ab8f5dc585881f3963
```
