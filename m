From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_15: 1.15.2 -> 1.15.4
Date: Fri, 21 Jul 2023 02:54:01 +0000
Message-ID: <243844.c1644914819@nixpkgs.nixlore.dev>
In-Reply-To: <243844@nixpkgs.nixlore.dev>
References: <243844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243844#issuecomment-1644914819
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243844-to-release-23.05 origin/release-23.05
cd .worktree/backport-243844-to-release-23.05
git checkout -b backport-243844-to-release-23.05
ancref=$(git merge-base 5a2c27c83272b01a984686fef9dca8341c750cee 853be7c712ac4a8b747ea590c54760422647c949)
git cherry-pick -x $ancref..853be7c712ac4a8b747ea590c54760422647c949
```
