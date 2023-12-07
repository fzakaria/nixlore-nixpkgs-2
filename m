From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 07 Dec 2023 20:42:47 +0000
Message-ID: <256324.c1846083784@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1846083784
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-256324-to-release-23.11 origin/release-23.11
cd .worktree/backport-256324-to-release-23.11
git switch --create backport-256324-to-release-23.11
git cherry-pick -x 4a25023c2ef6f05904d27867aab8e71c034198a9 397d95d07fd095a3fba459a694bd284be3c47899 8e800cedaf24f5ad9717463b809b0beef7677000 bfaefd0873a91aaffaae4254da5734f2fb311f48 0a7dacf94d879f7040c67ff7c3b0540ffe8a8782 aaf735eac97989ee924f2b3296d0d5200a6d734c 6179d88b7d98b7114840facfafb709b1f37b9aa8
```
