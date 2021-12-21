From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 1.1.6 -> 1.1.8, nomad_1_0: 1.0.12 -> 1.0.13
Date: Tue, 21 Dec 2021 18:25:37 +0000
Message-ID: <150762.c998999480@nixpkgs.nixlore.dev>
In-Reply-To: <150762@nixpkgs.nixlore.dev>
References: <150762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150762#issuecomment-998999480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150762-to-release-21.05 origin/release-21.05
cd .worktree/backport-150762-to-release-21.05
git checkout -b backport-150762-to-release-21.05
ancref=$(git merge-base dc6a5c46c0d04635938599d11dfa50c4cfd9379e 8068953a633de35856e91769e7846cac1472a0fc)
git cherry-pick -x $ancref..8068953a633de35856e91769e7846cac1472a0fc
```
