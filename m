From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: 2021-08-12 -> 0.10.1
Date: Thu, 19 Aug 2021 17:22:27 +0000
Message-ID: <134792.c902101522@nixpkgs.nixlore.dev>
In-Reply-To: <134792@nixpkgs.nixlore.dev>
References: <134792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134792#issuecomment-902101522
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134792-to-release-21.05 origin/release-21.05
cd .worktree/backport-134792-to-release-21.05
git checkout -b backport-134792-to-release-21.05
ancref=$(git merge-base 456481aa3dd633038c86635f3bcf83d339254119 dd39ec87f41db66ae4b9cb68e40cea811f863ebc)
git cherry-pick -x $ancref..dd39ec87f41db66ae4b9cb68e40cea811f863ebc
```
