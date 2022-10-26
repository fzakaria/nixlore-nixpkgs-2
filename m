From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for CVE-2022-3626, CVE-2022-3627, CVE-2022-3597, CVE-2022-3598 & CVE-2022-3570
Date: Wed, 26 Oct 2022 23:11:53 +0000
Message-ID: <197357.c1292761851@nixpkgs.nixlore.dev>
In-Reply-To: <197357@nixpkgs.nixlore.dev>
References: <197357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197357#issuecomment-1292761851
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-197357-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-197357-to-staging-22.05
git checkout -b backport-197357-to-staging-22.05
ancref=$(git merge-base 183b0a03e51bbd2b6afa1e4ce94513a7d6994c1b 3e01fa1496014fb74dfa311ee9307b43a9c5ea9b)
git cherry-pick -x $ancref..3e01fa1496014fb74dfa311ee9307b43a9c5ea9b
```
