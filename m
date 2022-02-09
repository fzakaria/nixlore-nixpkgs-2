From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.tools.synadm: 0.32 -> 0.33.1
Date: Wed, 09 Feb 2022 13:21:57 +0000
Message-ID: <158780.c1033755947@nixpkgs.nixlore.dev>
In-Reply-To: <158780@nixpkgs.nixlore.dev>
References: <158780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158780#issuecomment-1033755947
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158780-to-release-21.11 origin/release-21.11
cd .worktree/backport-158780-to-release-21.11
git checkout -b backport-158780-to-release-21.11
ancref=$(git merge-base 9fc8e0bb56e58f35f5f8bc1323e1325595b4cd89 381d870fa382af666f4342e12617369fc27532a2)
git cherry-pick -x $ancref..381d870fa382af666f4342e12617369fc27532a2
```
