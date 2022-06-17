From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uclibc-ng: 1.0.38 -> 1.0.41
Date: Fri, 17 Jun 2022 05:10:38 +0000
Message-ID: <177928.c1158496575@nixpkgs.nixlore.dev>
In-Reply-To: <177928@nixpkgs.nixlore.dev>
References: <177928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177928#issuecomment-1158496575
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-177928-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-177928-to-staging-21.11
git checkout -b backport-177928-to-staging-21.11
ancref=$(git merge-base 650410ef8b457f8d85e2981de3ea9114d9640b03 949579633ddf817daa7d29baf8abdc3c99c18e8d)
git cherry-pick -x $ancref..949579633ddf817daa7d29baf8abdc3c99c18e8d
```
