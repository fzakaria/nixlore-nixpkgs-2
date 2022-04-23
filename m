From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nextcloud-exporter: 0.5.0 -> 0.5.1
Date: Sat, 23 Apr 2022 07:56:58 +0000
Message-ID: <169807.c1107420486@nixpkgs.nixlore.dev>
In-Reply-To: <169807@nixpkgs.nixlore.dev>
References: <169807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169807#issuecomment-1107420486
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169807-to-release-21.11 origin/release-21.11
cd .worktree/backport-169807-to-release-21.11
git checkout -b backport-169807-to-release-21.11
ancref=$(git merge-base 5b2aaa628ff264b60e8dbaf19db19d15a3d14deb 04fd6e83f4fe8062324f5f6c6137129f8f0292f8)
git cherry-pick -x $ancref..04fd6e83f4fe8062324f5f6c6137129f8f0292f8
```
