From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.gym: Remove stale substituteInPlace, pythonPackages.*: Disable tests, treewide: update permanent url redirects
Date: Sat, 30 Jan 2021 23:33:21 +0000
Message-ID: <110824.c770297186@nixpkgs.nixlore.dev>
In-Reply-To: <110824@nixpkgs.nixlore.dev>
References: <110824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110824#issuecomment-770297186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110824` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python37Packages.rl-coach
- python38Packages.rl-coach
- python39Packages.baselines

  2 packages failed to build and are new build failures:

- python37Packages.baselines: log was empty
- python38Packages.baselines: log was empty

35 packages built:

- coloredlogs (python38Packages.coloredlogs)
- executor (python38Packages.executor)
- ocrmypdf
- python37Packages.capturer
- python37Packages.coloredlogs
- python37Packages.executor
- python37Packages.gym
- python37Packages.property-manager
- python37Packages.qimage2ndarray
- python37Packages.roboschool
- python37Packages.rotate-backups
- python37Packages.stytra
- python37Packages.update-dotdee
- python37Packages.zigpy-znp
- python38Packages.capturer
- python38Packages.gym
- python38Packages.property-manager
- python38Packages.qimage2ndarray
- python38Packages.roboschool
- rotate-backups (python38Packages.rotate-backups)
- python38Packages.stytra
- update-dotdee (python38Packages.update-dotdee)
- python38Packages.zigpy-znp
- python39Packages.capturer
- python39Packages.coloredlogs
- python39Packages.executor
- python39Packages.gym
- python39Packages.property-manager
- python39Packages.qimage2ndarray
- python39Packages.roboschool
- python39Packages.rotate-backups
- python39Packages.update-dotdee
- python39Packages.zigpy-znp
- qnotero
- rofimoji

build failures are because tensorflow fails to build on my machine.
