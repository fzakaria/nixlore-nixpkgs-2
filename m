From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wrangler: init
Date: Wed, 04 Jan 2023 12:00:46 +0000
Message-ID: <191069.c1370841092@nixpkgs.nixlore.dev>
In-Reply-To: <191069@nixpkgs.nixlore.dev>
References: <191069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191069#issuecomment-1370841092
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-191069-to-release-22.11 origin/release-22.11
cd .worktree/backport-191069-to-release-22.11
git checkout -b backport-191069-to-release-22.11
ancref=$(git merge-base b98c0518e475cd8a29bd6af48bbb22f6ddd362cf 902e3f83a7b4bd759b626db786c50dd7b5425a6e)
git cherry-pick -x $ancref..902e3f83a7b4bd759b626db786c50dd7b5425a6e
```
