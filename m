From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord-development: init at {0.0.216,0.0.8778}
Date: Fri, 05 May 2023 16:09:07 +0000
Message-ID: <226632.c1536475038@nixpkgs.nixlore.dev>
In-Reply-To: <226632@nixpkgs.nixlore.dev>
References: <226632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226632#issuecomment-1536475038
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-226632-to-release-22.11 origin/release-22.11
cd .worktree/backport-226632-to-release-22.11
git checkout -b backport-226632-to-release-22.11
ancref=$(git merge-base 826418fc35e4cd6e85a88edd389cb249a7aa9671 72bf1b54e557d45ed0633e2f91b38371b3e12fed)
git cherry-pick -x $ancref..72bf1b54e557d45ed0633e2f91b38371b3e12fed
```
