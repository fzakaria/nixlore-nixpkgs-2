From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hifile: 0.9.22.0 -> 0.10.1.0
Date: Sun, 13 Dec 2026 15:04:13 +0000
Message-ID: <600048.c7674640538@nixpkgs.nixlore.dev>
In-Reply-To: <600048@nixpkgs.nixlore.dev>
References: <600048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600048#issuecomment-7674640538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600048-to-release-26.11 origin/release-26.11
cd .worktree/backport-600048-to-release-26.11
git switch --create backport-600048-to-release-26.11
git cherry-pick -x f25c90903976a408472c59820135a3f1843c3629
```
