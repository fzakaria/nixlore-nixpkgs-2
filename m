From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.40.0 -> 3.40.1
Date: Tue, 03 Jan 2023 23:51:31 +0000
Message-ID: <208166.c1370338815@nixpkgs.nixlore.dev>
In-Reply-To: <208166@nixpkgs.nixlore.dev>
References: <208166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208166#issuecomment-1370338815
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-208166-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-208166-to-staging-22.11
git checkout -b backport-208166-to-staging-22.11
ancref=$(git merge-base 7c3dd9746143194c41d5f352e96d7af8a309bd39 a508d6de45b5ff7c8850fbedf55232e915078685)
git cherry-pick -x $ancref..a508d6de45b5ff7c8850fbedf55232e915078685
```
