From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 12 Oct 2023 22:54:11 +0000
Message-ID: <259070.c1760477901@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1760477901
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any benefit we get out of that arrangement?

I think the only one is that it allows the set of default hardening flags to be different for fortran, but this of course falls apart the second someone sets e.g. `hardeningEnable` and it reverts to a `NIX_HARDENING_ENABLE` based on the `mkDerivation` defaults.
