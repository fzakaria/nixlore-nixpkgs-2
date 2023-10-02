From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing: 6.6-rc3 -> 6.6-rc4 (plus some rt updates)
Date: Mon, 02 Oct 2023 11:31:36 +0000
Message-ID: <258543.c1742849255@nixpkgs.nixlore.dev>
In-Reply-To: <258543@nixpkgs.nixlore.dev>
References: <258543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258543#issuecomment-1742849255
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258543-to-release-23.05 origin/release-23.05
cd .worktree/backport-258543-to-release-23.05
git checkout -b backport-258543-to-release-23.05
ancref=$(git merge-base f902cb49892d300ff15cb237e48aa1cad79d68c3 1bf420fb6fd071f3893ceb51bd4ff6df81a123d2)
git cherry-pick -x $ancref..1bf420fb6fd071f3893ceb51bd4ff6df81a123d2
```
