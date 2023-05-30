From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxKernel.kernels: update
Date: Tue, 30 May 2023 20:31:09 +0000
Message-ID: <235010.c1569053758@nixpkgs.nixlore.dev>
In-Reply-To: <235010@nixpkgs.nixlore.dev>
References: <235010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235010#issuecomment-1569053758
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235010-to-release-22.11 origin/release-22.11
cd .worktree/backport-235010-to-release-22.11
git checkout -b backport-235010-to-release-22.11
ancref=$(git merge-base d960ef5911882d64d3a57358a438597b061f9f42 f17741766ac7b1575d8e3ccf5eab5f7b081c7a6e)
git cherry-pick -x $ancref..f17741766ac7b1575d8e3ccf5eab5f7b081c7a6e
```
