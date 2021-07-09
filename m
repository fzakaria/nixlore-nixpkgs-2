From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Electron
Date: Fri, 09 Jul 2021 08:09:27 +0000
Message-ID: <129703.c877001421@nixpkgs.nixlore.dev>
In-Reply-To: <129703@nixpkgs.nixlore.dev>
References: <129703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129703#issuecomment-877001421
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129703-to-release-21.05 origin/release-21.05
cd .worktree/backport-129703-to-release-21.05
git checkout -b backport-129703-to-release-21.05
ancref=$(git merge-base 664ebda061df7791a14aac226ccda5526d218632 7cb4e3bb01a14ae7a595a0043c3225c529ad02d0)
git cherry-pick -x $ancref..7cb4e3bb01a14ae7a595a0043c3225c529ad02d0
```
