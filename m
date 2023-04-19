From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer: 1.1.5 -> 1.1.7, singularity: 3.10.4 -> 3.11.1 and add test image-hello-cowsay
Date: Wed, 19 Apr 2023 07:45:08 +0000
Message-ID: <224683.c1514284832@nixpkgs.nixlore.dev>
In-Reply-To: <224683@nixpkgs.nixlore.dev>
References: <224683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224683#issuecomment-1514284832
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-224683-to-release-22.11 origin/release-22.11
cd .worktree/backport-224683-to-release-22.11
git checkout -b backport-224683-to-release-22.11
ancref=$(git merge-base 6f95dd4fd050daf017cae2dfeb1cea1ec0e4c1a1 722948a9429d89c7661d9fec89128ba9eae6eb54)
git cherry-pick -x $ancref..722948a9429d89c7661d9fec89128ba9eae6eb54
```
