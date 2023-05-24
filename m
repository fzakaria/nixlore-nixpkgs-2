From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: apply patch for HistoBin2D methods
Date: Wed, 24 May 2023 13:57:08 +0000
Message-ID: <233819.c1561210616@nixpkgs.nixlore.dev>
In-Reply-To: <233819@nixpkgs.nixlore.dev>
References: <233819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233819#issuecomment-1561210616
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233819-to-release-22.11 origin/release-22.11
cd .worktree/backport-233819-to-release-22.11
git checkout -b backport-233819-to-release-22.11
ancref=$(git merge-base 6e209918ad4520749633fbb9ee68f4b9a3688b21 706def0ade47454670f2e5ddb05ce861cb1077e1)
git cherry-pick -x $ancref..706def0ade47454670f2e5ddb05ce861cb1077e1
```
