From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.38.0 -> 0.39.1
Date: Fri, 05 Aug 2022 19:55:11 +0000
Message-ID: <185277.c1206807752@nixpkgs.nixlore.dev>
In-Reply-To: <185277@nixpkgs.nixlore.dev>
References: <185277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185277#issuecomment-1206807752
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185277-to-release-22.05 origin/release-22.05
cd .worktree/backport-185277-to-release-22.05
git checkout -b backport-185277-to-release-22.05
ancref=$(git merge-base cd6e5884c74d6dd6394d5a8697929621f7220552 03119abf6b7de3bb5c36efdeaa18c0fc296dbc87)
git cherry-pick -x $ancref..03119abf6b7de3bb5c36efdeaa18c0fc296dbc87
```
