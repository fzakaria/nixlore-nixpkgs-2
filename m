From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: add patch for CVE-2021-4048
Date: Sat, 25 Dec 2021 22:00:42 +0000
Message-ID: <150788.c1001075920@nixpkgs.nixlore.dev>
In-Reply-To: <150788@nixpkgs.nixlore.dev>
References: <150788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150788#issuecomment-1001075920
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150788-to-release-21.05 origin/release-21.05
cd .worktree/backport-150788-to-release-21.05
git checkout -b backport-150788-to-release-21.05
ancref=$(git merge-base cbee9da7f8fbe466be56bc4d2c6cc4d66ed73b61 6d952e40483a6951d585b79070872e81909409a9)
git cherry-pick -x $ancref..6d952e40483a6951d585b79070872e81909409a9
```
