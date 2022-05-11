From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 101.0.4951.54 -> 101.0.4951.64
Date: Wed, 11 May 2022 19:50:24 +0000
Message-ID: <172544.c1124225477@nixpkgs.nixlore.dev>
In-Reply-To: <172544@nixpkgs.nixlore.dev>
References: <172544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172544#issuecomment-1124225477
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172544-to-release-21.11 origin/release-21.11
cd .worktree/backport-172544-to-release-21.11
git checkout -b backport-172544-to-release-21.11
ancref=$(git merge-base e7fbe40e2080c8e04560fd90f821cccf8c1f2ffc 9a0ff61993e02bb9db5860d383866dc7537de148)
git cherry-pick -x $ancref..9a0ff61993e02bb9db5860d383866dc7537de148
```
