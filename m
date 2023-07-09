From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-ptb: 0.0.43 -> 0.0.44
Date: Sun, 09 Jul 2023 02:19:06 +0000
Message-ID: <242046.c1627576171@nixpkgs.nixlore.dev>
In-Reply-To: <242046@nixpkgs.nixlore.dev>
References: <242046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242046#issuecomment-1627576171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-242046-to-release-23.05 origin/release-23.05
cd .worktree/backport-242046-to-release-23.05
git checkout -b backport-242046-to-release-23.05
ancref=$(git merge-base e389943a24e924f2be34de19a3fcea73bb1674ef 3e17d44768e8ef792f7e106e45550482a3c0b30b)
git cherry-pick -x $ancref..3e17d44768e8ef792f7e106e45550482a3c0b30b
```
