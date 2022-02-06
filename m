From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patch for CVE-2022-22844
Date: Sun, 06 Feb 2022 13:58:01 +0000
Message-ID: <158180.c1030837759@nixpkgs.nixlore.dev>
In-Reply-To: <158180@nixpkgs.nixlore.dev>
References: <158180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158180#issuecomment-1030837759
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-158180-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-158180-to-staging-21.11
git checkout -b backport-158180-to-staging-21.11
ancref=$(git merge-base f48c4bb72d1d2e4e045b0583e6e9e92a7eea1a02 0f049646e6584cc8580a0b1e13390e0d06a86639)
git cherry-pick -x $ancref..0f049646e6584cc8580a0b1e13390e0d06a86639
```
