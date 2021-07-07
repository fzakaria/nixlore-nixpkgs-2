From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bore: init at 0.3.3
Date: Wed, 07 Jul 2021 03:44:26 +0000
Message-ID: <129295.c875250326@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295#issuecomment-875250326
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129295-to-release-21.05 origin/release-21.05
cd .worktree/backport-129295-to-release-21.05
git checkout -b backport-129295-to-release-21.05
ancref=$(git merge-base 2ec676a4d1cbf47542078b3213f54dd0861556d3 6b3be7f593d92540d669f4809df28508c363c321)
git cherry-pick -x $ancref..6b3be7f593d92540d669f4809df28508c363c321
```
