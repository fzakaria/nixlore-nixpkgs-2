From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.3 -> 0.1.4
Date: Sun, 17 Sep 2023 07:56:01 +0000
Message-ID: <255302.c1722418113@nixpkgs.nixlore.dev>
In-Reply-To: <255302@nixpkgs.nixlore.dev>
References: <255302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255302#issuecomment-1722418113
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255302-to-release-23.05 origin/release-23.05
cd .worktree/backport-255302-to-release-23.05
git checkout -b backport-255302-to-release-23.05
ancref=$(git merge-base 94e53969fc595901f63c243de99c00829b1a45d5 676f94431d82d0ccc408a4534fa6e22f03aca5ab)
git cherry-pick -x $ancref..676f94431d82d0ccc408a4534fa6e22f03aca5ab
```
