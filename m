From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum: 5.3.1 -> 5.3.2
Date: Wed, 03 May 2023 21:59:14 +0000
Message-ID: <229483.c1533807006@nixpkgs.nixlore.dev>
In-Reply-To: <229483@nixpkgs.nixlore.dev>
References: <229483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229483#issuecomment-1533807006
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-229483-to-release-22.11 origin/release-22.11
cd .worktree/backport-229483-to-release-22.11
git checkout -b backport-229483-to-release-22.11
ancref=$(git merge-base 2816ca91e19b935ded8f5b563c1c187d66c9deb1 8589d082c22a1f38d330dd8f7dc9f2520390f37c)
git cherry-pick -x $ancref..8589d082c22a1f38d330dd8f7dc9f2520390f37c
```
