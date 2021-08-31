From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: fix on x86_64-darwin
Date: Tue, 31 Aug 2021 07:50:38 +0000
Message-ID: <135989.c908987738@nixpkgs.nixlore.dev>
In-Reply-To: <135989@nixpkgs.nixlore.dev>
References: <135989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135989#issuecomment-908987738
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135989-to-release-21.05 origin/release-21.05
cd .worktree/backport-135989-to-release-21.05
git checkout -b backport-135989-to-release-21.05
ancref=$(git merge-base c0c88243ee64e4fd5bbedf3c79f411f0b942880c e2e44d9b5c6bf84b89d2f5bb7145e95923aa43f4)
git cherry-pick -x $ancref..e2e44d9b5c6bf84b89d2f5bb7145e95923aa43f4
```
