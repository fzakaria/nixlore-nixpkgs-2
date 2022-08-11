From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jql: 4.0.6 -> 4.0.7
Date: Thu, 11 Aug 2022 13:23:13 +0000
Message-ID: <185955.c1211984077@nixpkgs.nixlore.dev>
In-Reply-To: <185955@nixpkgs.nixlore.dev>
References: <185955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185955#issuecomment-1211984077
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185955-to-release-22.05 origin/release-22.05
cd .worktree/backport-185955-to-release-22.05
git checkout -b backport-185955-to-release-22.05
ancref=$(git merge-base ce92261bcb20acb90eed1aea2409bd892c44d160 f4138410fc645d0404ee884681f444a2c42816ce)
git cherry-pick -x $ancref..f4138410fc645d0404ee884681f444a2c42816ce
```
