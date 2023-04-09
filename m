From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 22.1.4 -> 22.1.5
Date: Sun, 09 Apr 2023 10:28:56 +0000
Message-ID: <225397.c1501096126@nixpkgs.nixlore.dev>
In-Reply-To: <225397@nixpkgs.nixlore.dev>
References: <225397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225397#issuecomment-1501096126
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225397-to-release-22.11 origin/release-22.11
cd .worktree/backport-225397-to-release-22.11
git checkout -b backport-225397-to-release-22.11
ancref=$(git merge-base 11c129c16f4051ad215ea7b0d297a6c7cf5d24d7 7f8f94d0a7b75257828bef4a385b4e5e078ef767)
git cherry-pick -x $ancref..7f8f94d0a7b75257828bef4a385b4e5e078ef767
```
