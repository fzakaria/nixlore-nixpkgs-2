From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: 8.0.30 -> 8.0.31
Date: Tue, 25 Oct 2022 19:31:08 +0000
Message-ID: <196838.c1291038744@nixpkgs.nixlore.dev>
In-Reply-To: <196838@nixpkgs.nixlore.dev>
References: <196838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196838#issuecomment-1291038744
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196838-to-release-22.05 origin/release-22.05
cd .worktree/backport-196838-to-release-22.05
git checkout -b backport-196838-to-release-22.05
ancref=$(git merge-base ba90bab628277d977d3a381e91d4ce0af4ea4f91 23511ff5b64143dfc1f60313f3eb6842fe3d9b37)
git cherry-pick -x $ancref..23511ff5b64143dfc1f60313f3eb6842fe3d9b37
```
