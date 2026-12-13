From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.16.0 -> 10.17.0
Date: Sun, 13 Dec 2026 05:30:42 +0000
Message-ID: <601594.c7666751715@nixpkgs.nixlore.dev>
In-Reply-To: <601594@nixpkgs.nixlore.dev>
References: <601594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601594#issuecomment-7666751715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-601594-to-release-26.11 origin/release-26.11
cd .worktree/backport-601594-to-release-26.11
git switch --create backport-601594-to-release-26.11
git cherry-pick -x 831e863d8230c63382de85a06f7b3faefbf9d62d
```
