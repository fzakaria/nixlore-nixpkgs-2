From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 108.0.2 -> 109.0; firefox-esr-unwrapped: 102.6.0esr -> 102.7.0esr
Date: Tue, 17 Jan 2023 14:43:26 +0000
Message-ID: <211140.c1385534599@nixpkgs.nixlore.dev>
In-Reply-To: <211140@nixpkgs.nixlore.dev>
References: <211140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211140#issuecomment-1385534599
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211140-to-release-22.11 origin/release-22.11
cd .worktree/backport-211140-to-release-22.11
git checkout -b backport-211140-to-release-22.11
ancref=$(git merge-base e5c46497e147060ccfeae134b8e4be026e82d439 5cd6108b145d2d131f179327bc3484b46718ba98)
git cherry-pick -x $ancref..5cd6108b145d2d131f179327bc3484b46718ba98
```
