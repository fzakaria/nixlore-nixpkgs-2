From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: don't install test binaries
Date: Thu, 08 Apr 2021 23:54:42 +0000
Message-ID: <118818.c816307618@nixpkgs.nixlore.dev>
In-Reply-To: <118818@nixpkgs.nixlore.dev>
References: <118818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118818#issuecomment-816307618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118818` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python38Packages.shap
- python38Packages.skorch
- python39Packages.skorch

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.pywick: log was empty
- python39Packages.pywick: log was empty

10 packages built:

- python38Packages.ignite
- python38Packages.rising
- python38Packages.slicer
- python38Packages.tensorboardx
- python38Packages.test-tube
- python39Packages.ignite
- python39Packages.rising
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube
