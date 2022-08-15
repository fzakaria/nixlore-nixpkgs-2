From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: statically link spdlog
Date: Mon, 15 Aug 2022 17:00:37 +0000
Message-ID: <185016.c1215379962@nixpkgs.nixlore.dev>
In-Reply-To: <185016@nixpkgs.nixlore.dev>
References: <185016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185016#issuecomment-1215379962
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185016-to-release-22.05 origin/release-22.05
cd .worktree/backport-185016-to-release-22.05
git checkout -b backport-185016-to-release-22.05
ancref=$(git merge-base f049d7dedfd98d9aff9c07ac377b5fe8620fc0c3 2d6481a4fd35069c271bbb2967a4c59989b010fc)
git cherry-pick -x $ancref..2d6481a4fd35069c271bbb2967a4c59989b010fc
```
