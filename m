From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Linux kernel updates 2022-10-05
Date: Thu, 06 Oct 2022 05:02:15 +0000
Message-ID: <194618.c1269316155@nixpkgs.nixlore.dev>
In-Reply-To: <194618@nixpkgs.nixlore.dev>
References: <194618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194618#issuecomment-1269316155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194618-to-release-22.05 origin/release-22.05
cd .worktree/backport-194618-to-release-22.05
git checkout -b backport-194618-to-release-22.05
ancref=$(git merge-base a6b35af6d345b626b73cc3e4723bb9c0fe0a8d75 287084ca5b2b209f357d4cd7eab894c78e4d288f)
git cherry-pick -x $ancref..287084ca5b2b209f357d4cd7eab894c78e4d288f
```
