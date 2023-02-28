From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcdf-cxx4: during tests, use netcdf's installed plugins
Date: Tue, 28 Feb 2023 00:11:42 +0000
Message-ID: <218675.c1447319319@nixpkgs.nixlore.dev>
In-Reply-To: <218675@nixpkgs.nixlore.dev>
References: <218675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218675#issuecomment-1447319319
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218675-to-release-22.11 origin/release-22.11
cd .worktree/backport-218675-to-release-22.11
git checkout -b backport-218675-to-release-22.11
ancref=$(git merge-base cdebb2e68fa1b2b83223a78fa6581b602bcb00d6 de8e79c9ba13bc023278cf0d35990738108b9b8a)
git cherry-pick -x $ancref..de8e79c9ba13bc023278cf0d35990738108b9b8a
```
