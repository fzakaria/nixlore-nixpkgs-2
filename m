From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.7.3 -> 3.7.4
Date: Tue, 03 Jan 2023 13:44:32 +0000
Message-ID: <208523.c1369786537@nixpkgs.nixlore.dev>
In-Reply-To: <208523@nixpkgs.nixlore.dev>
References: <208523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208523#issuecomment-1369786537
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208523-to-release-22.11 origin/release-22.11
cd .worktree/backport-208523-to-release-22.11
git checkout -b backport-208523-to-release-22.11
ancref=$(git merge-base 2f32ba7f449b47d1b8ea2796fa521030f1c20169 cde346ccd522b09595abce60631b087665811075)
git cherry-pick -x $ancref..cde346ccd522b09595abce60631b087665811075
```
