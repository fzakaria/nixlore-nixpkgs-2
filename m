From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Mon, 31 May 2021 13:00:29 +0000
Message-ID: <125066.c851475277@nixpkgs.nixlore.dev>
In-Reply-To: <125066@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#issuecomment-851475277
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125066-to-release-20.09 origin/release-20.09
cd .worktree/backport-125066-to-release-20.09
git checkout -b backport-125066-to-release-20.09
ancref=$(git merge-base ec1d8d52a390dd4bf42ca074e954461468d7fec2 16ce96934052e728445e57e5c9b1242dbfa836bd)
git cherry-pick -x $ancref..16ce96934052e728445e57e5c9b1242dbfa836bd
```
