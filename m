From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmfile: set HELM_PLUGINS if pluginsDir is given
Date: Wed, 26 Jul 2023 21:59:56 +0000
Message-ID: <231312.c1652555639@nixpkgs.nixlore.dev>
In-Reply-To: <231312@nixpkgs.nixlore.dev>
References: <231312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231312#issuecomment-1652555639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-231312-to-release-23.05 origin/release-23.05
cd .worktree/backport-231312-to-release-23.05
git checkout -b backport-231312-to-release-23.05
ancref=$(git merge-base 931999d13b29aed0c85b4d24d1afe665bd7a8f9b 9a93bd165e5a132315d660231a77c3f3ced88095)
git cherry-pick -x $ancref..9a93bd165e5a132315d660231a77c3f3ced88095
```
