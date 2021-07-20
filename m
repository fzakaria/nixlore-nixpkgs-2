From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.84.4 -> 0.85.0
Date: Tue, 20 Jul 2021 07:28:33 +0000
Message-ID: <129451.c883162799@nixpkgs.nixlore.dev>
In-Reply-To: <129451@nixpkgs.nixlore.dev>
References: <129451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129451#issuecomment-883162799
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129451-to-release-21.05 origin/release-21.05
cd .worktree/backport-129451-to-release-21.05
git checkout -b backport-129451-to-release-21.05
ancref=$(git merge-base d04381419435bcc1044cbe206bf717e818cdbcaa fc956a6d2cb1f904c4c7a4c2196ed82d9f7581dd)
git cherry-pick -x $ancref..fc956a6d2cb1f904c4c7a4c2196ed82d9f7581dd
```
