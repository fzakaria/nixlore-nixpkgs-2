From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.gym: Remove stale substituteInPlace, pythonPackages.*: Disable tests, treewide: update permanent url redirects
Date: Tue, 26 Jan 2021 17:27:41 +0000
Message-ID: <110824.c767700765@nixpkgs.nixlore.dev>
In-Reply-To: <110824@nixpkgs.nixlore.dev>
References: <110824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110824#issuecomment-767700765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110824` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- python37Packages.baselines
- python37Packages.gym
- python37Packages.rl-coach
- python37Packages.roboschool
- python38Packages.baselines
- python38Packages.gym
- python38Packages.rl-coach
- python38Packages.roboschool
- python39Packages.baselines
- python39Packages.gym
- python39Packages.roboschool

  10 packages failed to build and are new build failures:

- python37Packages.coloredlogs: log https://termbin.com/qst3 <https://termbin.com/qst3>
- python37Packages.executor: log was empty
- python37Packages.property-manager: log was empty
- python37Packages.rotate-backups: log was empty
- python37Packages.update-dotdee: log was empty
- python39Packages.coloredlogs: log https://termbin.com/54dp <https://termbin.com/54dp>
- python39Packages.executor: log was empty
- python39Packages.property-manager: log was empty
- python39Packages.rotate-backups: log was empty
- python39Packages.update-dotdee: log was empty

12 packages built:

- python37Packages.capturer
- python37Packages.pyres
- python37Packages.qimage2ndarray
- python37Packages.stytra
- python38Packages.capturer
- python38Packages.pyres
- python38Packages.qimage2ndarray
- python38Packages.stytra
- python39Packages.capturer
- python39Packages.pyres
- python39Packages.qimage2ndarray
- qnotero

Failing because hanging tests which I needed to kill.
