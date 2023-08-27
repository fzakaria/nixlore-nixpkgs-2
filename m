From: "mariuskimmina" <mariuskimmina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnquery: init at 9.11.0
Date: Sun, 27 Aug 2023 05:16:00 +0000
Message-ID: <251554.c1694572818@nixpkgs.nixlore.dev>
In-Reply-To: <251554@nixpkgs.nixlore.dev>
References: <251554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251554#issuecomment-1694572818
X-GitHub-Login: mariuskimmina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review seems to have failed at the hash. Maybe you could redo it?
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/zxpky2jz73wckpzdna41yb4c41r7m541-source.drv':
>          specified: sha256-vSckQ49Mskqdewi4GcTZGu6069HeTG+A84M2ccsqudg=
>             got:    sha256-cOKZRcwlzznhn31Pz28YrisO12pb9c0ULjTL/mnwOdE=
> error: 1 dependencies of derivation '/nix/store/x7m6mlvnadfg9x26rrqk5gr69lcnjy0r-cnquery-8.24.2-go-modules.drv' failed to build
> ```

Locally I first made this package with version `8.23.2` instead of `8.24.2` .
When I changed the version I expected the hash to change but somehow `nix-build -A cnquery` kept working fine so I didn't change it. What should I have done locally to recalculate the hash?
