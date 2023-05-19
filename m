From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ungoogled-chromium: 113.0.5672.93 -> 113.0.5672.126
Date: Fri, 19 May 2023 22:58:44 +0000
Message-ID: <232865.c1555355142@nixpkgs.nixlore.dev>
In-Reply-To: <232865@nixpkgs.nixlore.dev>
References: <232865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232865#issuecomment-1555355142
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-232865-to-release-22.11 origin/release-22.11
cd .worktree/backport-232865-to-release-22.11
git checkout -b backport-232865-to-release-22.11
ancref=$(git merge-base 70a79a41e60543d04535af2ec11ab8389397c995 9b942da0bd0e41fe44b16793705d5cf141a0632a)
git cherry-pick -x $ancref..9b942da0bd0e41fe44b16793705d5cf141a0632a
```
