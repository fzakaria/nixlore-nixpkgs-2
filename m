From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.7 -> 1.39.8
Date: Sat, 22 Jul 2023 18:12:04 +0000
Message-ID: <244119.c1646642435@nixpkgs.nixlore.dev>
In-Reply-To: <244119@nixpkgs.nixlore.dev>
References: <244119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244119#issuecomment-1646642435
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244119-to-release-23.05 origin/release-23.05
cd .worktree/backport-244119-to-release-23.05
git checkout -b backport-244119-to-release-23.05
ancref=$(git merge-base dde86f133fae73fe85efbc868f1572dd39c87e88 e5a20914cae9e8ac162f9bc557ce5e6bfcb869b6)
git cherry-pick -x $ancref..e5a20914cae9e8ac162f9bc557ce5e6bfcb869b6
```
