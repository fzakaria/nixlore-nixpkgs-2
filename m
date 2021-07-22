From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: add patch for CVE-2020-14387
Date: Thu, 22 Jul 2021 00:56:18 +0000
Message-ID: <130545.c884591153@nixpkgs.nixlore.dev>
In-Reply-To: <130545@nixpkgs.nixlore.dev>
References: <130545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130545#issuecomment-884591153
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-130545-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-130545-to-staging-21.05
git checkout -b backport-130545-to-staging-21.05
ancref=$(git merge-base 09be4e7750385071130d8c08413afbff792ca53b a08ee2292caa8a676332c695d7d46bd38c235931)
git cherry-pick -x $ancref..a08ee2292caa8a676332c695d7d46bd38c235931
```
