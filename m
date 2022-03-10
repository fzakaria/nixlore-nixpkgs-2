From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] soundfile: Fix build on aarch64-darwin
Date: Thu, 10 Mar 2022 15:08:55 +0000
Message-ID: <161668.c1064163690@nixpkgs.nixlore.dev>
In-Reply-To: <161668@nixpkgs.nixlore.dev>
References: <161668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161668#issuecomment-1064163690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 161668` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- python39Packages.elegy: log was empty

4 packages built:

- python310Packages.soundfile (python310Packages.pysoundfile)
- python39Packages.coqui-trainer
- python39Packages.librosa
- python39Packages.soundfile (python39Packages.pysoundfile)
