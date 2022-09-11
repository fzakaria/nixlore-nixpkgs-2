From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopencl: 2022.1.6 -> 2022.2.3
Date: Sun, 11 Sep 2022 11:42:42 +0000
Message-ID: <190519.r1103287740@nixpkgs.nixlore.dev>
In-Reply-To: <190519@nixpkgs.nixlore.dev>
References: <190519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190519#pullrequestreview-1103287740
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 190055` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sasview

  8 packages built:

- python310Packages.loopy
- python310Packages.pyopencl
- python310Packages.reikna
- python310Packages.sasmodels
- python39Packages.loopy
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels

Looks like the 2022.2.1 upgrade is a resolution to the failing build: https://hydra.nixos.org/build/188336459

sasview is failing because of numpy API removals, which should be fixed with https://github.com/SasView/sasview/pull/2178/files, but still unreleased :disappointed:

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
