From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: rename elixir_ls to elixir-ls
Date: Thu, 23 Mar 2023 18:47:08 +0000
Message-ID: <222248.c1481723303@nixpkgs.nixlore.dev>
In-Reply-To: <222248@nixpkgs.nixlore.dev>
References: <222248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222248#issuecomment-1481723303
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222248-to-release-22.11 origin/release-22.11
cd .worktree/backport-222248-to-release-22.11
git checkout -b backport-222248-to-release-22.11
ancref=$(git merge-base 283a0ab1cbe274476630e3d43c9e0928dd6a59db a4a837f03187491da2c65c743c0bbbdd4a2254e3)
git cherry-pick -x $ancref..a4a837f03187491da2c65c743c0bbbdd4a2254e3
```
