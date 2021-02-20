From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Sat, 20 Feb 2021 01:38:59 +0000
Message-ID: <101651.c782517321@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-782517321
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fyi #96336 (comment)
> 
> Yeah I don't understand how @zhaofengli was able to cross compile nix with boost.
> I still get the same error just with `nix-build -A pkgsCross.riscv64.boost` and his instructions.

For Nix I bumped the boost dependency to boost17x (see my comment). I haven't touched this thing for a while, but you can try [my old tree](https://github.com/zhaofengli/nixpkgs/tree/riscv-hacks). Hopefully we can get somewhere further before I receive the HiFive Unmatched board later next month.
