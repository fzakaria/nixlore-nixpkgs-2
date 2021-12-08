From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] libjxl: add patch for CVE-2021-22564
Date: Wed, 08 Dec 2021 01:09:18 +0000
Message-ID: <148770.c988399219@nixpkgs.nixlore.dev>
In-Reply-To: <148770@nixpkgs.nixlore.dev>
References: <148770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148770#issuecomment-988399219
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-148770-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-148770-to-staging-21.05
git checkout -b backport-148770-to-staging-21.05
ancref=$(git merge-base 1b9a09cbf6a38915b5f888a7aee01fb4b4dc9feb 9184c19b250e88da1174bb43249782e23cee75a3)
git cherry-pick -x $ancref..9184c19b250e88da1174bb43249782e23cee75a3
```
