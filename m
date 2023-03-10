From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux kernel updates 2023-03-10
Date: Fri, 10 Mar 2023 12:31:59 +0000
Message-ID: <220468.c1463739866@nixpkgs.nixlore.dev>
In-Reply-To: <220468@nixpkgs.nixlore.dev>
References: <220468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220468#issuecomment-1463739866
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220468-to-release-22.11 origin/release-22.11
cd .worktree/backport-220468-to-release-22.11
git checkout -b backport-220468-to-release-22.11
ancref=$(git merge-base c233aa68adf677462ff93775a0fe315f52f38437 fd9da3532ffd5a4c8f5b84537c8abb500d9bf0cf)
git cherry-pick -x $ancref..fd9da3532ffd5a4c8f5b84537c8abb500d9bf0cf
```
