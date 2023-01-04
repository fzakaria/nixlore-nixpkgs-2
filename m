From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Support `cargo:rustc-link-arg` and some friends from build.rs
Date: Wed, 04 Jan 2023 03:27:49 +0000
Message-ID: <203766.c1370447779@nixpkgs.nixlore.dev>
In-Reply-To: <203766@nixpkgs.nixlore.dev>
References: <203766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203766#issuecomment-1370447779
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203766-to-release-22.11 origin/release-22.11
cd .worktree/backport-203766-to-release-22.11
git checkout -b backport-203766-to-release-22.11
ancref=$(git merge-base e622103f4b372b5cd8c0a189c2d819aa8f21c2d7 fde3b57055a370dd43041b38ef07af66c86fbc3e)
git cherry-pick -x $ancref..fde3b57055a370dd43041b38ef07af66c86fbc3e
```
