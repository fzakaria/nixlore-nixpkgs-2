From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.18 -> 0.0.19
Date: Thu, 11 Aug 2022 02:19:53 +0000
Message-ID: <185953.c1211487391@nixpkgs.nixlore.dev>
In-Reply-To: <185953@nixpkgs.nixlore.dev>
References: <185953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185953#issuecomment-1211487391
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185953-to-release-22.05 origin/release-22.05
cd .worktree/backport-185953-to-release-22.05
git checkout -b backport-185953-to-release-22.05
ancref=$(git merge-base 314182c2cd36f9a37060f094df522ca4f47dae76 1f2b951a1f68ae56986aa3831f0889615aa7ebaf)
git cherry-pick -x $ancref..1f2b951a1f68ae56986aa3831f0889615aa7ebaf
```
