From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 22 Aug 2020 22:25:34 +0000
Message-ID: <95901.c678702626@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-678702626
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have some incoming changes to `systemd-boot-builder.py` to support "boot counters" here: https://github.com/NixOS/nixpkgs/pull/84204
This involves keeping track of the boot counter state associated with each entry, which are optional counters included in the filename after a `+` symbol: e.g. `nixos-generation-200+2-1.conf`.
 
Having the loader entry generation in two different languages would make changes like this much more difficult.  I wonder if the aversion to python in the minimal closure has changed at all since the apparently successful refactor to enable `mypy` type checking in `nixops`.
