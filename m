From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:50:39 +0000
Message-ID: <178901.r1064243274@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#pullrequestreview-1064243274
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking good so far! Keep at it!

Would you please rebase your commits to follow the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) format? One commit per package.

Also, please rebase your work on top of either the master or staging branch, as i get the following when trying to build this pr with `nixpkgs-review`:

```
Auto-merging maintainers/maintainer-list.nix
CONFLICT (content): Merge conflict in maintainers/maintainer-list.nix
Auto-merging pkgs/development/python-modules/watchfiles/default.nix
CONFLICT (content): Merge conflict in pkgs/development/python-modules/watchfiles/default.nix
Auto-merging pkgs/top-level/all-packages.nix
CONFLICT (content): Merge conflict in pkgs/top-level/all-packages.nix
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge failed
```
