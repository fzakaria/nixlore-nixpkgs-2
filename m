From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.38.0 -> 5.39.0
Date: Tue, 19 Apr 2022 16:28:51 +0000
Message-ID: <169333.c1102852819@nixpkgs.nixlore.dev>
In-Reply-To: <169333@nixpkgs.nixlore.dev>
References: <169333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169333#issuecomment-1102852819
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169333-to-release-21.11 origin/release-21.11
cd .worktree/backport-169333-to-release-21.11
git checkout -b backport-169333-to-release-21.11
ancref=$(git merge-base e22337c8707f42e21938dc729643fa8904d33aeb 4230a224535362d11f1bdb7f2ac39562ee71caba)
git cherry-pick -x $ancref..4230a224535362d11f1bdb7f2ac39562ee71caba
```
