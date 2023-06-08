From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin-unwrapped: patch future glxtest/vaapitest binaries
Date: Thu, 08 Jun 2023 11:52:24 +0000
Message-ID: <236632.c1582441910@nixpkgs.nixlore.dev>
In-Reply-To: <236632@nixpkgs.nixlore.dev>
References: <236632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236632#issuecomment-1582441910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236632-to-release-23.05 origin/release-23.05
cd .worktree/backport-236632-to-release-23.05
git checkout -b backport-236632-to-release-23.05
ancref=$(git merge-base 3cf7afb5bc6e5690fdb7ca423ea4d72a8810019c 125277ff467578fe48918a4d0a24b9586693fdf7)
git cherry-pick -x $ancref..125277ff467578fe48918a4d0a24b9586693fdf7
```
