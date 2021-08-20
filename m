From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: patch CVE-2020-18032
Date: Fri, 20 Aug 2021 08:32:39 +0000
Message-ID: <124737.c902530294@nixpkgs.nixlore.dev>
In-Reply-To: <124737@nixpkgs.nixlore.dev>
References: <124737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124737#issuecomment-902530294
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124737-to-release-21.05 origin/release-21.05
cd .worktree/backport-124737-to-release-21.05
git checkout -b backport-124737-to-release-21.05
ancref=$(git merge-base 2a3a7f2e8674f95c9fb890b37e049aa956989392 b4e8099795072dc2ba7fa39898e9bda1db4246ee)
git cherry-pick -x $ancref..b4e8099795072dc2ba7fa39898e9bda1db4246ee
```
