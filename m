From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Mon, 26 Sep 2022 04:12:10 +0000
Message-ID: <178002.c1257449568@nixpkgs.nixlore.dev>
In-Reply-To: <178002@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#issuecomment-1257449568
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178002-to-release-22.05 origin/release-22.05
cd .worktree/backport-178002-to-release-22.05
git checkout -b backport-178002-to-release-22.05
ancref=$(git merge-base e17b079679d75b59934e02664fec6b214b2779e9 b0c9efc83620660122f54c370ace2bacc38c1732)
git cherry-pick -x $ancref..b0c9efc83620660122f54c370ace2bacc38c1732
```
