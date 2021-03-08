From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cairosvg: 2.5.1 -> 2.5.2; pythonPackages.celery: add missing requirement; cleanups, format,
Date: Mon, 08 Mar 2021 00:48:21 +0000
Message-ID: <115361.c792391896@nixpkgs.nixlore.dev>
In-Reply-To: <115361@nixpkgs.nixlore.dev>
References: <115361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115361#issuecomment-792391896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115361` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- csvkit
- python38Packages.agate-sql
- python39Packages.agate-sql

  1 package failed to build and already failed to build on hydra master:

- ansible-lint: log was empty

  2 packages failed to build and are new build failures:

- (python38Packages.ansible-lint): log was empty
- biboumi: log was empty

12 packages built:

- ansible (ansible_2_10)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- kargo
- palp
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.dopy
- python38Packages.pytest-ansible
- python39Packages.ansible
- python39Packages.dopy
- python39Packages.pytest-ansible
