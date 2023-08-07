From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zig 0.11 incompatible with zigHook build flags
Date: Mon, 07 Aug 2023 09:03:00 +0000
Message-ID: <247696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247696
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `zigHook` sets some build flags:

https://github.com/NixOS/nixpkgs/blob/aa255c2790130a72342c5fa183527fe044ca0404/pkgs/development/compilers/zig/setup-hook.sh#L23

But in Zig 0.11, `-Drelease-safe=true` is not valid, and the replacement would be `-Doptimize=ReleaseSafe`

I'm not yet enough of a Nix wizard to know exactly how to override this, or how to fix it.

It looks like there has been much discussion on this already:

https://github.com/NixOS/nixpkgs/blob/aa255c2790130a72342c5fa183527fe044ca0404/pkgs/development/compilers/zig/setup-hook.sh#L3C1-L21C70

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247696
