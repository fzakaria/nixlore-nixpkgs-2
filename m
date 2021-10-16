From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Sat, 16 Oct 2021 17:16:53 +0000
Message-ID: <122562.c944958684@nixpkgs.nixlore.dev>
In-Reply-To: <122562@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#issuecomment-944958684
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-122562-to-release-21.05 origin/release-21.05
cd .worktree/backport-122562-to-release-21.05
git checkout -b backport-122562-to-release-21.05
ancref=$(git merge-base 329f38c54f59aa9fb065e8dfa40231432fb2e660 a14f1b0f1915ee8b34b8771bfe080b0c16e9f993)
git cherry-pick -x $ancref..a14f1b0f1915ee8b34b8771bfe080b0c16e9f993
```
