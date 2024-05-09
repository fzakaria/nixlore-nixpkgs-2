From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.6+k3s1 -> 1.26.9+k3s1
Date: Thu, 09 May 2024 14:01:10 +0000
Message-ID: <259936.c2102722428@nixpkgs.nixlore.dev>
In-Reply-To: <259936@nixpkgs.nixlore.dev>
References: <259936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259936#issuecomment-2102722428
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-259936-to-release-23.11 origin/release-23.11
cd .worktree/backport-259936-to-release-23.11
git switch --create backport-259936-to-release-23.11
git cherry-pick -x 21411716361eecbe408597578e33b9e02767be36
```
