From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: 95.0.1 -> 95.0.2
Date: Thu, 23 Dec 2021 14:49:28 +0000
Message-ID: <151384.c1000353262@nixpkgs.nixlore.dev>
In-Reply-To: <151384@nixpkgs.nixlore.dev>
References: <151384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151384#issuecomment-1000353262
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151384-to-release-21.05 origin/release-21.05
cd .worktree/backport-151384-to-release-21.05
git checkout -b backport-151384-to-release-21.05
ancref=$(git merge-base d87b72206aadebe6722944f541f55d33fd7046fb a233df3bc97aebbbd95e20171549d321dc2b35a6)
git cherry-pick -x $ancref..a233df3bc97aebbbd95e20171549d321dc2b35a6
```
