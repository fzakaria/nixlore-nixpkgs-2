From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf_0_4: 0.4.0 -> 0.4.1
Date: Tue, 05 Jul 2022 22:56:23 +0000
Message-ID: <179620.c1175581414@nixpkgs.nixlore.dev>
In-Reply-To: <179620@nixpkgs.nixlore.dev>
References: <179620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179620#issuecomment-1175581414
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179620-to-release-22.05 origin/release-22.05
cd .worktree/backport-179620-to-release-22.05
git checkout -b backport-179620-to-release-22.05
ancref=$(git merge-base eded0d654ceffd5d29113c396af268bcbfea0b8d d10999d7335191ec644cf89ba81624a73300f893)
git cherry-pick -x $ancref..d10999d7335191ec644cf89ba81624a73300f893
```
