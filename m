From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {php82, php83}: Bump {8.2.10 -> 8.2.11, 8.3.0RC2 -> 8.3.0RC3}
Date: Fri, 29 Sep 2023 06:11:58 +0000
Message-ID: <257864.c1740361411@nixpkgs.nixlore.dev>
In-Reply-To: <257864@nixpkgs.nixlore.dev>
References: <257864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257864#issuecomment-1740361411
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257864-to-release-23.05 origin/release-23.05
cd .worktree/backport-257864-to-release-23.05
git checkout -b backport-257864-to-release-23.05
ancref=$(git merge-base ef1b2ae152978df4a61068482e2ec238ff5481c0 c6aba275aa02829001c3f9199e477f076b1574ee)
git cherry-pick -x $ancref..c6aba275aa02829001c3f9199e477f076b1574ee
```
