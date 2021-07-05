From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk.frameworks.CoreSymbolication: expose under SDK 11.0
Date: Mon, 05 Jul 2021 19:29:41 +0000
Message-ID: <129292.c874295203@nixpkgs.nixlore.dev>
In-Reply-To: <129292@nixpkgs.nixlore.dev>
References: <129292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129292#issuecomment-874295203
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129292-to-release-21.05 origin/release-21.05
cd .worktree/backport-129292-to-release-21.05
git checkout -b backport-129292-to-release-21.05
ancref=$(git merge-base f8bebb9a94781ac55d73e0992b60b3d2b640503f a7be563707ef20bec6741baa2083b293e360ec31)
git cherry-pick -x $ancref..a7be563707ef20bec6741baa2083b293e360ec31
```
