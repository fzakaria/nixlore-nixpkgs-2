From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.23 -> 0.0.25
Date: Wed, 04 Jan 2023 12:39:19 +0000
Message-ID: <208737.c1370878612@nixpkgs.nixlore.dev>
In-Reply-To: <208737@nixpkgs.nixlore.dev>
References: <208737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208737#issuecomment-1370878612
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208737-to-release-22.11 origin/release-22.11
cd .worktree/backport-208737-to-release-22.11
git checkout -b backport-208737-to-release-22.11
ancref=$(git merge-base 2c4b97d6a0eb6beead204afd4e67c63ea1ad06a0 b5987e098dadaf1f6f131dc0a590f328b1ed412f)
git cherry-pick -x $ancref..b5987e098dadaf1f6f131dc0a590f328b1ed412f
```
