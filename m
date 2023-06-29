From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-optimize: mark broken
Date: Thu, 29 Jun 2023 10:40:33 +0000
Message-ID: <235003.c1612850166@nixpkgs.nixlore.dev>
In-Reply-To: <235003@nixpkgs.nixlore.dev>
References: <235003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235003#issuecomment-1612850166
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235003-to-release-22.11 origin/release-22.11
cd .worktree/backport-235003-to-release-22.11
git checkout -b backport-235003-to-release-22.11
ancref=$(git merge-base 5d2c96aa044f2e4df880e8187d74b2c6f5e8aca2 172f721a57b5235b828d1f4cfee546ce3ecc7627)
git cherry-pick -x $ancref..172f721a57b5235b828d1f4cfee546ce3ecc7627
```
