From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox, firefox-bin: 96.0.3 -> 97.0; firefox-esr: 91.5.1esr -> 91.6.0esr
Date: Tue, 08 Feb 2022 17:31:17 +0000
Message-ID: <158491.c1032876309@nixpkgs.nixlore.dev>
In-Reply-To: <158491@nixpkgs.nixlore.dev>
References: <158491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158491#issuecomment-1032876309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-158491-to-release-21.11 origin/release-21.11
cd .worktree/backport-158491-to-release-21.11
git checkout -b backport-158491-to-release-21.11
ancref=$(git merge-base 21e7625d6854a95d1ecb4e463a7f1e52513ad7b4 f448fc739446db64e42e7870d7484d09c213acaa)
git cherry-pick -x $ancref..f448fc739446db64e42e7870d7484d09c213acaa
```
