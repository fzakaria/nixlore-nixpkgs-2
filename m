From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 25 Jun 2022 22:44:15 +0000
Message-ID: <177733.c1166373428@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1166373428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure what the best action would be. `SuccessExitStatus` is related but won't work around `set -e`.
> 
> @dotlambda I don't see any `set -e` call in the module, only a `set -o pipefail`. What were you referencing here?

https://github.com/NixOS/nixpkgs/blob/7cdc4dd5d1a2869d6e3c089f960ed6feae06ae77/nixos/lib/systemd-lib.nix#L250
