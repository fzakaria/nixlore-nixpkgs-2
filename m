From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnix-lsp: 0.2.3 -> 0.2.4
Date: Mon, 31 Jan 2022 11:39:05 +0000
Message-ID: <157458.c1025649295@nixpkgs.nixlore.dev>
In-Reply-To: <157458@nixpkgs.nixlore.dev>
References: <157458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157458#issuecomment-1025649295
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157458-to-release-21.11 origin/release-21.11
cd .worktree/backport-157458-to-release-21.11
git checkout -b backport-157458-to-release-21.11
ancref=$(git merge-base 777442a9cbd8988bcc2c3a8ed63ad922ef366366 733886758e1f3bf07f38e9bdfcb6f56af1c57eef)
git cherry-pick -x $ancref..733886758e1f3bf07f38e9bdfcb6f56af1c57eef
```
