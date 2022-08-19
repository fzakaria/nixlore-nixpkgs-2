From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird*: 102.0.3 -> 102.1.2
Date: Fri, 19 Aug 2022 18:06:52 +0000
Message-ID: <187428.c1220962852@nixpkgs.nixlore.dev>
In-Reply-To: <187428@nixpkgs.nixlore.dev>
References: <187428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187428#issuecomment-1220962852
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187428-to-release-22.05 origin/release-22.05
cd .worktree/backport-187428-to-release-22.05
git checkout -b backport-187428-to-release-22.05
ancref=$(git merge-base 29a242d4d6e4b422de0912be4eb419e3b0997e61 f4e93a3ded837ea8b49e7dec899bc8e19ff2690f)
git cherry-pick -x $ancref..f4e93a3ded837ea8b49e7dec899bc8e19ff2690f
```
