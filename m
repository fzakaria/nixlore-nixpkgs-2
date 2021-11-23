From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.47.0 -> 1.47.1
Date: Tue, 23 Nov 2021 12:58:09 +0000
Message-ID: <147116.c976493921@nixpkgs.nixlore.dev>
In-Reply-To: <147116@nixpkgs.nixlore.dev>
References: <147116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147116#issuecomment-976493921
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147116-to-release-21.05 origin/release-21.05
cd .worktree/backport-147116-to-release-21.05
git checkout -b backport-147116-to-release-21.05
ancref=$(git merge-base cd1f94959b806b7c2cb079eaca54201816c66300 1cc5df0346c486952924542d971fbed14a4da5ce)
git cherry-pick -x $ancref..1cc5df0346c486952924542d971fbed14a4da5ce
```
