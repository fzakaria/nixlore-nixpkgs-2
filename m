From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.protonvpn-nm-lib: 3.12.0 -> 3.13.0
Date: Mon, 19 Sep 2022 07:44:08 +0000
Message-ID: <191761.c1250678301@nixpkgs.nixlore.dev>
In-Reply-To: <191761@nixpkgs.nixlore.dev>
References: <191761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191761#issuecomment-1250678301
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191761-to-release-22.05 origin/release-22.05
cd .worktree/backport-191761-to-release-22.05
git checkout -b backport-191761-to-release-22.05
ancref=$(git merge-base 0a1cc2f37585703e792cbdfc7e596382e03ead14 c3b64c1cb3c3b556184cf757a536ff94a0103780)
git cherry-pick -x $ancref..c3b64c1cb3c3b556184cf757a536ff94a0103780
```
