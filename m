From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 31 Oct 2025 17:38:10 +0000
Message-ID: <213263.c3474144634@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-3474144634
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have:

- [`xp-pen-g430-driver`](https://github.com/NixOS/nixpkgs/blob/4aafbc1090761d652b1ed726120a1212fd463cad/pkgs/by-name/xp/xp-pen-g430-driver/package.nix)
- [`xp-pen-deco-01-v2-driver`](https://github.com/NixOS/nixpkgs/blob/4aafbc1090761d652b1ed726120a1212fd463cad/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix)
- [`xppen_3` and `xppen_4`](https://github.com/NixOS/nixpkgs/pull/351647)

Looks like the latter supports the [Star G430](https://www.xp-pen.com/download/star-g430.html) and [Deco 01 V2](https://www.xp-pen.com/download/deco-01-v2.html), so we can drop two the device-specific packages?
