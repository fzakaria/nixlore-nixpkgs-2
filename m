From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supermin: init at 5.2.2
Date: Thu, 12 Jan 2023 01:13:21 +0000
Message-ID: <204096.c1379684288@nixpkgs.nixlore.dev>
In-Reply-To: <204096@nixpkgs.nixlore.dev>
References: <204096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204096#issuecomment-1379684288
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-204096-to-release-22.11 origin/release-22.11
cd .worktree/backport-204096-to-release-22.11
git checkout -b backport-204096-to-release-22.11
ancref=$(git merge-base 94ba1055239297f21cdbb275027604d88722cd10 2074ae19702b40ffc1552c122bae1dcabc642ed0)
git cherry-pick -x $ancref..2074ae19702b40ffc1552c122bae1dcabc642ed0
```
