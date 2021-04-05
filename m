From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Mon, 05 Apr 2021 06:35:27 +0000
Message-ID: <117961.c813220750@nixpkgs.nixlore.dev>
In-Reply-To: <117961@nixpkgs.nixlore.dev>
References: <117961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-813220750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aaand both [bonding](https://hydra.nixos.org/build/140802352) [tests](https://hydra.nixos.org/build/140801289) got broken by this bump, too.  I can reliably reproduce the issues locally &ndash; success is really fast; "failure" gets it struck forever.

_In [the last evaluation](https://hydra.nixos.org/build/140802036#tabs-constituents) these are the only remaining blockers for the `nixos-unstable` channel (which is almost a week behind now)._
