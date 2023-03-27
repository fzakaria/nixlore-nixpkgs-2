From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Mon, 27 Mar 2023 12:00:29 +0000
Message-ID: <220450.c1485017633@nixpkgs.nixlore.dev>
In-Reply-To: <220450@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#issuecomment-1485017633
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220450-to-release-22.11 origin/release-22.11
cd .worktree/backport-220450-to-release-22.11
git checkout -b backport-220450-to-release-22.11
ancref=$(git merge-base bd3de7859d87e1f53375941fe2ee937e0f5b97ef 1addf91b0b24b8c8556bf5c484a7382f6fd4a6e8)
git cherry-pick -x $ancref..1addf91b0b24b8c8556bf5c484a7382f6fd4a6e8
```
