From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: add patch for CVE-2021-32055
Date: Mon, 31 May 2021 08:07:32 +0000
Message-ID: <124960.c851296869@nixpkgs.nixlore.dev>
In-Reply-To: <124960@nixpkgs.nixlore.dev>
References: <124960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124960#issuecomment-851296869
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-124960-to-release-20.09 origin/release-20.09
cd .worktree/backport-124960-to-release-20.09
git checkout -b backport-124960-to-release-20.09
ancref=$(git merge-base 219d8381bdebfc37468953f8b5edfb2ddafa2961 edcde75b989c69d566b8da67db2fa7351ca3c191)
git cherry-pick -x $ancref..edcde75b989c69d566b8da67db2fa7351ca3c191
```
