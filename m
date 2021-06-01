From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: 5.0.0 -> 5.0.1
Date: Tue, 01 Jun 2021 07:57:07 +0000
Message-ID: <125003.c851912935@nixpkgs.nixlore.dev>
In-Reply-To: <125003@nixpkgs.nixlore.dev>
References: <125003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125003#issuecomment-851912935
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125003-to-release-21.05 origin/release-21.05
cd .worktree/backport-125003-to-release-21.05
git checkout -b backport-125003-to-release-21.05
ancref=$(git merge-base 6094bec3c3cb811800f6f71a8951328487b6df8c 09202ef1a89aa9cda237a5c06aad9f8825a93b8b)
git cherry-pick -x $ancref..09202ef1a89aa9cda237a5c06aad9f8825a93b8b
```
