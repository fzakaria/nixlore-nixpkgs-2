From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsolv: Build without RPM dependency on darwin
Date: Sun, 15 Jan 2023 15:21:18 +0000
Message-ID: <205811.c1383178740@nixpkgs.nixlore.dev>
In-Reply-To: <205811@nixpkgs.nixlore.dev>
References: <205811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205811#issuecomment-1383178740
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205811-to-release-22.11 origin/release-22.11
cd .worktree/backport-205811-to-release-22.11
git checkout -b backport-205811-to-release-22.11
ancref=$(git merge-base f5509d9daa7905be98d476c7e16b91bcf25fb43d 50b9e24d53fd2a1f9a493eb6955bb3658a061cb6)
git cherry-pick -x $ancref..50b9e24d53fd2a1f9a493eb6955bb3658a061cb6
```
