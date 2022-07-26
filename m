From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 102.0.2 -> 102.0.3
Date: Tue, 26 Jul 2022 23:19:28 +0000
Message-ID: <182942.c1196075834@nixpkgs.nixlore.dev>
In-Reply-To: <182942@nixpkgs.nixlore.dev>
References: <182942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182942#issuecomment-1196075834
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182942-to-release-22.05 origin/release-22.05
cd .worktree/backport-182942-to-release-22.05
git checkout -b backport-182942-to-release-22.05
ancref=$(git merge-base ce49cb7792a7ffd65ef352dda1110a4e4a204eac f05adf5fafa4a794947be298337c18e6944e686f)
git cherry-pick -x $ancref..f05adf5fafa4a794947be298337c18e6944e686f
```
