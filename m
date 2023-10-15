From: "rndmono" <rndmono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib fails to cross-compile for arm-embedded
Date: Sun, 15 Oct 2023 16:17:40 +0000
Message-ID: <188817.c1763437511@nixpkgs.nixlore.dev>
In-Reply-To: <188817@nixpkgs.nixlore.dev>
References: <188817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188817#issuecomment-1763437511
X-GitHub-Login: rndmono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue and was told (on NixOS Matrix) to either omit `.buildPackages` or use `.__splicedPackages`.
> 
> ```shell
> $ nix build nixpkgs#pkgsCross.arm-embedded.__splicedPackages.newlib
> $ nix build nixpkgs#pkgsCross.arm-embedded.newlib
> ```
> 
> Both of the above commands finish successfully on 22.11.

Thank you! I can confirm that this still works on 23.05.
