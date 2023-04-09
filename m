From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 7.2.1
Date: Sun, 09 Apr 2023 14:37:08 +0000
Message-ID: <224976.c1501143772@nixpkgs.nixlore.dev>
In-Reply-To: <224976@nixpkgs.nixlore.dev>
References: <224976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224976#issuecomment-1501143772
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-224976-to-release-22.11 origin/release-22.11
cd .worktree/backport-224976-to-release-22.11
git checkout -b backport-224976-to-release-22.11
ancref=$(git merge-base 409ee92d62682563aad4e1ca637fed7b0b350ad9 991c10b4ee2785ccd3e821e6b8ee57382f01fa9e)
git cherry-pick -x $ancref..991c10b4ee2785ccd3e821e6b8ee57382f01fa9e
```
