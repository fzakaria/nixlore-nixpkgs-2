From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: ld.gold error with unreadable /lib on aarch64-linux aka nix-on-droid
Date: Wed, 02 Feb 2022 23:19:10 +0000
Message-ID: <155722.c1028449077@nixpkgs.nixlore.dev>
In-Reply-To: <155722@nixpkgs.nixlore.dev>
References: <155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155722#issuecomment-1028449077
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked for help here: https://discourse.nixos.org/t/linker-error-on-aarch64-linux/17296

And here:
https://github.com/t184256/nix-on-droid/discussions/170_

For a reproduction of this see  https://github.com/573/aarch64-linux-ld-issue155722-reproduce as well (Actions, nix-build section).

Workaround: I still can start `cabal new-repl` bypassing the linker and in the repl i. e. run `main`.
