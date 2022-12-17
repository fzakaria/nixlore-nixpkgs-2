From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] sqlite: add patch for CVE-2022-46908
Date: Sat, 17 Dec 2022 17:21:28 +0000
Message-ID: <205966.c1356340995@nixpkgs.nixlore.dev>
In-Reply-To: <205966@nixpkgs.nixlore.dev>
References: <205966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205966#issuecomment-1356340995
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-205966-to-release-22.05 origin/release-22.05
cd .worktree/backport-205966-to-release-22.05
git checkout -b backport-205966-to-release-22.05
ancref=$(git merge-base 79db445db5f6303922501597171bd16816736719 a7a2489afd1a5d30a33d5673bcc46d700b224f32)
git cherry-pick -x $ancref..a7a2489afd1a5d30a33d5673bcc46d700b224f32
```
