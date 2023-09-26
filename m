From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.92.1 -> 1.93.0
Date: Tue, 26 Sep 2023 23:04:53 +0000
Message-ID: <257469.c1736419708@nixpkgs.nixlore.dev>
In-Reply-To: <257469@nixpkgs.nixlore.dev>
References: <257469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257469#issuecomment-1736419708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257469-to-release-23.05 origin/release-23.05
cd .worktree/backport-257469-to-release-23.05
git checkout -b backport-257469-to-release-23.05
ancref=$(git merge-base 9e089e294fef810cfad70843f5e4506349a363f4 33f5fb167ef14032badcf70481c63b825a654145)
git cherry-pick -x $ancref..33f5fb167ef14032badcf70481c63b825a654145
```
