From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: ignore haskellPackages.hs-mesos
Date: Tue, 08 Feb 2022 18:34:25 +0000
Message-ID: <158656.c1032934947@nixpkgs.nixlore.dev>
In-Reply-To: <158656@nixpkgs.nixlore.dev>
References: <158656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158656#issuecomment-1032934947
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158656-to-release-21.11 origin/release-21.11
cd .worktree/backport-158656-to-release-21.11
git checkout -b backport-158656-to-release-21.11
ancref=$(git merge-base 767aa38fd5981ef97d611de37d63e1fcddd00a09 b8ec9cbbba86c371b735afc6d810b5a05b891f19)
git cherry-pick -x $ancref..b8ec9cbbba86c371b735afc6d810b5a05b891f19
```
