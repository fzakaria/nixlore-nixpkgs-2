From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: remove host header restrictions for blob download
Date: Fri, 25 Aug 2023 03:01:50 +0000
Message-ID: <246647.c1692687853@nixpkgs.nixlore.dev>
In-Reply-To: <246647@nixpkgs.nixlore.dev>
References: <246647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246647#issuecomment-1692687853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246647-to-release-23.05 origin/release-23.05
cd .worktree/backport-246647-to-release-23.05
git checkout -b backport-246647-to-release-23.05
ancref=$(git merge-base 48a8ef355b3df50a237d685b39e94b5eb5a186a5 9bca13980fae8b6362646a4ce86a9eeabec23bf1)
git cherry-pick -x $ancref..9bca13980fae8b6362646a4ce86a9eeabec23bf1
```
