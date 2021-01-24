From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.coloredlogs: disable tests on darwin
Date: Sun, 24 Jan 2021 11:08:37 +0000
Message-ID: <96037.c766329612@nixpkgs.nixlore.dev>
In-Reply-To: <96037@nixpkgs.nixlore.dev>
References: <96037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96037#issuecomment-766329612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 96037` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build and are new build failures:

- python37Packages.coloredlogs: log https://termbin.com/mj6c <https://termbin.com/mj6c>
- python37Packages.executor: log was empty
- python37Packages.property-manager: log was empty
- python37Packages.rotate-backups: log was empty
- python37Packages.update-dotdee: log was empty
- python39Packages.coloredlogs: log was empty
- python39Packages.executor: log was empty
- python39Packages.property-manager: log was empty
- python39Packages.rotate-backups: log was empty
- python39Packages.update-dotdee: log was empty

5 packages built:

- coloredlogs (python38Packages.coloredlogs)
- executor (python38Packages.executor)
- python38Packages.property-manager
- rotate-backups (python38Packages.rotate-backups)
- update-dotdee (python38Packages.update-dotdee)

I think I needed to kill something in that nixpkgs-review because it hang for hours.
