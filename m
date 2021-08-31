From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.8.1 -> 1.8.2
Date: Tue, 31 Aug 2021 20:09:42 +0000
Message-ID: <136311.c909591063@nixpkgs.nixlore.dev>
In-Reply-To: <136311@nixpkgs.nixlore.dev>
References: <136311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136311#issuecomment-909591063
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136311-to-release-21.05 origin/release-21.05
cd .worktree/backport-136311-to-release-21.05
git checkout -b backport-136311-to-release-21.05
ancref=$(git merge-base 52008d2a05a54c8df2da9bf90627b994e030b541 29c70e8b88e1f2ae25f44691d34ffdb073d575f5)
git cherry-pick -x $ancref..29c70e8b88e1f2ae25f44691d34ffdb073d575f5
```
