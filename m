From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 110.0b4 -> 110.0b6
Date: Fri, 27 Jan 2023 19:23:50 +0000
Message-ID: <212973.c1406973768@nixpkgs.nixlore.dev>
In-Reply-To: <212973@nixpkgs.nixlore.dev>
References: <212973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212973#issuecomment-1406973768
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212973-to-release-22.11 origin/release-22.11
cd .worktree/backport-212973-to-release-22.11
git checkout -b backport-212973-to-release-22.11
ancref=$(git merge-base 6173948c03942a3eaff2e18c7375f4f79c3b1739 1b6cfaa00205bf255faae7a9d05b98b607735c6a)
git cherry-pick -x $ancref..1b6cfaa00205bf255faae7a9d05b98b607735c6a
```
