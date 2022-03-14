From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at 0.0.4
Date: Mon, 14 Mar 2022 16:18:08 +0000
Message-ID: <162664.c1067019587@nixpkgs.nixlore.dev>
In-Reply-To: <162664@nixpkgs.nixlore.dev>
References: <162664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162664#issuecomment-1067019587
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162664-to-release-21.11 origin/release-21.11
cd .worktree/backport-162664-to-release-21.11
git checkout -b backport-162664-to-release-21.11
ancref=$(git merge-base 3f51820f399b15ff34927f1a1de550ada73feed4 fb3ef16f527767c7e61c06c1209344f72a9236b6)
git cherry-pick -x $ancref..fb3ef16f527767c7e61c06c1209344f72a9236b6
```
