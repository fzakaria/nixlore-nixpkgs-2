From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Mon, 24 Oct 2022 11:30:02 +0000
Message-ID: <173949.c1288897081@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1288897081
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-173949-to-release-22.05 origin/release-22.05
cd .worktree/backport-173949-to-release-22.05
git checkout -b backport-173949-to-release-22.05
ancref=$(git merge-base cfbef7e94f71e7ebd9281918978927555d48db02 ed71173841618bd4c69f40d07fb467ccabc5db0b)
git cherry-pick -x $ancref..ed71173841618bd4c69f40d07fb467ccabc5db0b
```
