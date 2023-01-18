From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 108.0.2-1 -> 109.0-1
Date: Wed, 18 Jan 2023 06:48:11 +0000
Message-ID: <211232.c1386569217@nixpkgs.nixlore.dev>
In-Reply-To: <211232@nixpkgs.nixlore.dev>
References: <211232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211232#issuecomment-1386569217
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211232-to-release-22.11 origin/release-22.11
cd .worktree/backport-211232-to-release-22.11
git checkout -b backport-211232-to-release-22.11
ancref=$(git merge-base d126d1729872f0b758b198a63a98f8943293951a 777af4cd29b58ef9b78480660796226716280c10)
git cherry-pick -x $ancref..777af4cd29b58ef9b78480660796226716280c10
```
