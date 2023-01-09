From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate toplevel {build,host,target}Platform
Date: Mon, 09 Jan 2023 19:31:26 +0000
Message-ID: <209816.c1376173804@nixpkgs.nixlore.dev>
In-Reply-To: <209816@nixpkgs.nixlore.dev>
References: <209816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209816#issuecomment-1376173804
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nixos-install-tools.x86_64-linux                                                                                 /nix/store
>
> thats because nixos-install-tools depends on the nixpkgs revision
> 
> https://github.com/NixOS/nixpkgs/blob/b326f62dcf5713f1d10b4c03da36dfa06ee7a72d/nixos/modules/installer/tools/tools.nix#L58

TIL! Thank you!
