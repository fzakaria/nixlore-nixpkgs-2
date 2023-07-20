From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.106.0 -> 1.107.1
Date: Thu, 20 Jul 2023 21:01:20 +0000
Message-ID: <243972.c1644600868@nixpkgs.nixlore.dev>
In-Reply-To: <243972@nixpkgs.nixlore.dev>
References: <243972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243972#issuecomment-1644600868
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243972-to-release-23.05 origin/release-23.05
cd .worktree/backport-243972-to-release-23.05
git checkout -b backport-243972-to-release-23.05
ancref=$(git merge-base da4daed57aef4e790b1dbebbf72811eb617791a3 a88798a9907dbd61bcd7780e079cc6b75ef13374)
git cherry-pick -x $ancref..a88798a9907dbd61bcd7780e079cc6b75ef13374
```
