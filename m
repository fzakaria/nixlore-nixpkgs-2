From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mlflow: unbreak
Date: Thu, 11 May 2023 12:38:16 +0000
Message-ID: <225007.c1543922890@nixpkgs.nixlore.dev>
In-Reply-To: <225007@nixpkgs.nixlore.dev>
References: <225007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225007#issuecomment-1543922890
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225007-to-release-22.11 origin/release-22.11
cd .worktree/backport-225007-to-release-22.11
git checkout -b backport-225007-to-release-22.11
ancref=$(git merge-base 3cde9b5e4dbc83ea6ac3e9ff4fde8784a49eb5cb dd0e45a02f8fef48f27c7a595de864268daaed82)
git cherry-pick -x $ancref..dd0e45a02f8fef48f27c7a595de864268daaed82
```
