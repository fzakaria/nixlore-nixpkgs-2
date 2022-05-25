From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: 3.19.0 -> 3.20.1
Date: Wed, 25 May 2022 18:49:31 +0000
Message-ID: <174565.c1137717706@nixpkgs.nixlore.dev>
In-Reply-To: <174565@nixpkgs.nixlore.dev>
References: <174565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174565#issuecomment-1137717706
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174565-to-release-21.11 origin/release-21.11
cd .worktree/backport-174565-to-release-21.11
git checkout -b backport-174565-to-release-21.11
ancref=$(git merge-base 6ed33abaffe5d306b98845158fb6dbbbd2bb81b8 0e006cd850af4cee9d6f1c223c53d34eccf9bfb5)
git cherry-pick -x $ancref..0e006cd850af4cee9d6f1c223c53d34eccf9bfb5
```
