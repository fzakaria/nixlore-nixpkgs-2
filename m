From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: ld.gold error with unreadable /lib on aarch64-linux aka nix-on-droid
Date: Tue, 24 Jan 2023 13:23:33 +0000
Message-ID: <155722.c1401943894@nixpkgs.nixlore.dev>
In-Reply-To: <155722@nixpkgs.nixlore.dev>
References: <155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155722#issuecomment-1401943894
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unreadable "/lib" issue is ingrained to how  nix-on-droid (linked https://github.com/t184256/nix-on-droid/discussions/170 above) works, hence I emulated the behaviour https://github.com/573/aarch64-linux-ld-issue155722-reproduce/blob/8a54fd8/.github/workflows/test.yml#L24.

There doesn't seem to be means to handle such circumstance using the linker so I close this for now.

A follow up issue (this time using a remote builder as suggested in https://github.com/t184256/nix-on-droid/discussions/170) is here at https://github.com/haskell/cabal/issues/7950.

Feel free to follow the other ticket or re-open here in case of new findings.
