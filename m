From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove k4leg
Date: Thu, 22 Sep 2022 17:37:24 +0000
Message-ID: <192457.c1255344233@nixpkgs.nixlore.dev>
In-Reply-To: <192457@nixpkgs.nixlore.dev>
References: <192457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192457#issuecomment-1255344233
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192457-to-release-22.05 origin/release-22.05
cd .worktree/backport-192457-to-release-22.05
git checkout -b backport-192457-to-release-22.05
ancref=$(git merge-base 7198c8e1b570aa9c5594e0afa1fb8cef88b609a7 08705d784d4b3c99facd52e13ea50ce38d44f986)
git cherry-pick -x $ancref..08705d784d4b3c99facd52e13ea50ce38d44f986
```
