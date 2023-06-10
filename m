From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitscheme: 11.2 -> 12.1
Date: Sat, 10 Jun 2023 20:45:50 +0000
Message-ID: <231686.c1585812866@nixpkgs.nixlore.dev>
In-Reply-To: <231686@nixpkgs.nixlore.dev>
References: <231686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231686#issuecomment-1585812866
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-231686-to-release-23.05 origin/release-23.05
cd .worktree/backport-231686-to-release-23.05
git checkout -b backport-231686-to-release-23.05
ancref=$(git merge-base 2b60f353f6a0c4a6b8ad3385ee96876add33ad8e a9fb7b6cdee967659505d08be3449bb1c9742f36)
git cherry-pick -x $ancref..a9fb7b6cdee967659505d08be3449bb1c9742f36
```
