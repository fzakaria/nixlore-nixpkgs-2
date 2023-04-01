From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.10.0 -> 15.10.1
Date: Sat, 01 Apr 2023 21:00:27 +0000
Message-ID: <224029.c1493119595@nixpkgs.nixlore.dev>
In-Reply-To: <224029@nixpkgs.nixlore.dev>
References: <224029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224029#issuecomment-1493119595
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-224029-to-release-22.11 origin/release-22.11
cd .worktree/backport-224029-to-release-22.11
git checkout -b backport-224029-to-release-22.11
ancref=$(git merge-base cd757ecd60f0fc65846fbff77dbbc0a781922f29 ae0ed72576fd0c08c1c2285e337e2fac3862f758)
git cherry-pick -x $ancref..ae0ed72576fd0c08c1c2285e337e2fac3862f758
```
