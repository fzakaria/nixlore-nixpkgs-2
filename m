From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add -device virtio-keyboard to opts
Date: Sun, 19 Dec 2021 15:20:57 +0000
Message-ID: <149936.c997409899@nixpkgs.nixlore.dev>
In-Reply-To: <149936@nixpkgs.nixlore.dev>
References: <149936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149936#issuecomment-997409899
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149936-to-release-21.05 origin/release-21.05
cd .worktree/backport-149936-to-release-21.05
git checkout -b backport-149936-to-release-21.05
ancref=$(git merge-base 296081d9fa5a0606de52c72c3a9f2eb19f42a6ca 39c5525cb157b09dc5eae482bcff82a1c477ad2f)
git cherry-pick -x $ancref..39c5525cb157b09dc5eae482bcff82a1c477ad2f
```
