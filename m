From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {AdoptOpenJDK, OpenJDK, JetBrainsRuntime}: updates
Date: Sun, 18 Jun 2023 18:46:16 +0000
Message-ID: <237667.c1596235227@nixpkgs.nixlore.dev>
In-Reply-To: <237667@nixpkgs.nixlore.dev>
References: <237667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237667#issuecomment-1596235227
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-237667-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-237667-to-staging-22.11
git checkout -b backport-237667-to-staging-22.11
ancref=$(git merge-base f76683b6c66c7cbec471620da828a55f28770330 d106eaeb837d2892fbf2afc9deb62ad864916fd9)
git cherry-pick -x $ancref..d106eaeb837d2892fbf2afc9deb62ad864916fd9
```
