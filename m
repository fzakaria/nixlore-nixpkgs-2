From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: add patches for CVE-2022-23537 & CVE-2022-23547
Date: Mon, 09 Jan 2023 20:18:58 +0000
Message-ID: <209500.c1376265072@nixpkgs.nixlore.dev>
In-Reply-To: <209500@nixpkgs.nixlore.dev>
References: <209500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209500#issuecomment-1376265072
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209500-to-release-22.11 origin/release-22.11
cd .worktree/backport-209500-to-release-22.11
git checkout -b backport-209500-to-release-22.11
ancref=$(git merge-base bffa3339285915c9dd68935453e44ac4eff4d511 513b8129397e8643bb8629ac098aba2bd44c2104)
git cherry-pick -x $ancref..513b8129397e8643bb8629ac098aba2bd44c2104
```
