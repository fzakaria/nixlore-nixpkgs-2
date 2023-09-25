From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sabnzbd-exporter: init at 0.1.70
Date: Mon, 25 Sep 2023 10:10:14 +0000
Message-ID: <248925.c1733363757@nixpkgs.nixlore.dev>
In-Reply-To: <248925@nixpkgs.nixlore.dev>
References: <248925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248925#issuecomment-1733363757
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248925-to-release-23.05 origin/release-23.05
cd .worktree/backport-248925-to-release-23.05
git checkout -b backport-248925-to-release-23.05
ancref=$(git merge-base c88c1f5a3678e6862493fb84f93c8fb95f75ea4e 5e75b3630247c5be083a8af40ebe3c5528f531f4)
git cherry-pick -x $ancref..5e75b3630247c5be083a8af40ebe3c5528f531f4
```
