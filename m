From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish70: 7.0.0 -> 7.0.1
Date: Wed, 24 Nov 2021 16:46:07 +0000
Message-ID: <147168.c978049906@nixpkgs.nixlore.dev>
In-Reply-To: <147168@nixpkgs.nixlore.dev>
References: <147168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147168#issuecomment-978049906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147168-to-release-21.05 origin/release-21.05
cd .worktree/backport-147168-to-release-21.05
git checkout -b backport-147168-to-release-21.05
ancref=$(git merge-base db22325869a05e376dbab1c31ea7664dd5fcf860 d1d48675c4e42fb03294188ec3ee25b6c5ef0773)
git cherry-pick -x $ancref..d1d48675c4e42fb03294188ec3ee25b6c5ef0773
```
