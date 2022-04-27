From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasmin-compiler: init at 21.0
Date: Wed, 27 Apr 2022 10:58:54 +0000
Message-ID: <169417.c1110863495@nixpkgs.nixlore.dev>
In-Reply-To: <169417@nixpkgs.nixlore.dev>
References: <169417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169417#issuecomment-1110863495
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169417-to-release-21.11 origin/release-21.11
cd .worktree/backport-169417-to-release-21.11
git checkout -b backport-169417-to-release-21.11
ancref=$(git merge-base 2e42bc36efeee725e5db4ee9f1712791e30c1568 333262b5ee6dcb4cf43a1246c1ebdabab56aed81)
git cherry-pick -x $ancref..333262b5ee6dcb4cf43a1246c1ebdabab56aed81
```
