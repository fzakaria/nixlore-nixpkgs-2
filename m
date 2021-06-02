From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Wed, 02 Jun 2021 15:10:17 +0000
Message-ID: <124567.c853110219@nixpkgs.nixlore.dev>
In-Reply-To: <124567@nixpkgs.nixlore.dev>
References: <124567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124567#issuecomment-853110219
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-124567-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-124567-to-staging-21.05
git checkout -b backport-124567-to-staging-21.05
ancref=$(git merge-base 3227025acfb9e7de043aea3c8fc30ad57a9d22a6 2acd087dca93a3b589721b3ec32d13d9150684bb)
git cherry-pick -x $ancref..2acd087dca93a3b589721b3ec32d13d9150684bb
```
