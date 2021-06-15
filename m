From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Tue, 15 Jun 2021 18:48:59 +0000
Message-ID: <124888.c861748635@nixpkgs.nixlore.dev>
In-Reply-To: <124888@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#issuecomment-861748635
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124888-to-release-21.05 origin/release-21.05
cd .worktree/backport-124888-to-release-21.05
git checkout -b backport-124888-to-release-21.05
ancref=$(git merge-base 16b157c3462f547e989faf7a74203bf0f44a9c94 5efbcf8d7eef8a6380dafb9fbfb6420b1e051da9)
git cherry-pick -x $ancref..5efbcf8d7eef8a6380dafb9fbfb6420b1e051da9
```
