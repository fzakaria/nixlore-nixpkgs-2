From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv can't bootstrap on macOS 11.0 Big Sur
Date: Wed, 25 Nov 2020 11:46:05 +0000
Message-ID: <104580.c733658060@nixpkgs.nixlore.dev>
In-Reply-To: <104580@nixpkgs.nixlore.dev>
References: <104580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104580#issuecomment-733658060
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's another issue in stage2 with `Security/boot.nix` which gets referenced by configd.
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/Security/boot.nix#L18-L19

For what it's worth, those referenced files do exist on Big Sur. Still not good for purity though.
