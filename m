From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 110.0b6 -> 110.0b7
Date: Thu, 02 Feb 2023 00:59:32 +0000
Message-ID: <213796.c1412994639@nixpkgs.nixlore.dev>
In-Reply-To: <213796@nixpkgs.nixlore.dev>
References: <213796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213796#issuecomment-1412994639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-213796-to-release-22.11 origin/release-22.11
cd .worktree/backport-213796-to-release-22.11
git checkout -b backport-213796-to-release-22.11
ancref=$(git merge-base 96d4702261d2b6238348d93e35d24373842cef59 dce1f55c1db67d8e415d423c690e0b36e179cf41)
git cherry-pick -x $ancref..dce1f55c1db67d8e415d423c690e0b36e179cf41
```
