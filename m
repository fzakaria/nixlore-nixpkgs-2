From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: fix expired certs in tests
Date: Sat, 02 Jul 2022 09:18:57 +0000
Message-ID: <179882.c1172867027@nixpkgs.nixlore.dev>
In-Reply-To: <179882@nixpkgs.nixlore.dev>
References: <179882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179882#issuecomment-1172867027
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179882-to-release-22.05 origin/release-22.05
cd .worktree/backport-179882-to-release-22.05
git checkout -b backport-179882-to-release-22.05
ancref=$(git merge-base 6f9359a504ae930346156b2428b47d48d950aea3 cd0c2b23749bc4084e7ff5f3643a581aa193f84a)
git cherry-pick -x $ancref..cd0c2b23749bc4084e7ff5f3643a581aa193f84a
```
