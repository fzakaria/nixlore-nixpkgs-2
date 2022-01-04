From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gvfs: fix libmtp udev package path for realz
Date: Tue, 04 Jan 2022 18:38:33 +0000
Message-ID: <153501.c1005073673@nixpkgs.nixlore.dev>
In-Reply-To: <153501@nixpkgs.nixlore.dev>
References: <153501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153501#issuecomment-1005073673
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153501-to-release-21.11 origin/release-21.11
cd .worktree/backport-153501-to-release-21.11
git checkout -b backport-153501-to-release-21.11
ancref=$(git merge-base e4bae527703dffad609a2acd535d78cb75a03800 dafaecb3b969c44b2496026fc2788dde78bf5e9f)
git cherry-pick -x $ancref..dafaecb3b969c44b2496026fc2788dde78bf5e9f
```
