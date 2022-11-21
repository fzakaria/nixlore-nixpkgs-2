From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 21:06:50 +0000
Message-ID: <195606.c1322641632@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1322641632
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the version chains

My point is that some crystal compiler packages are using the binary from github or the output of a nix package. For example: 

- [Crystal 1.1 nix package depends on Crystal 1.0 nix package](https://github.com/NixOS/nixpkgs/blob/392df0cf61d6d2ea4a370d266a32dad0eb61adda/pkgs/development/compilers/crystal/default.nix#L283)
- [Crystal 1.6 nix package depends on Crystal 1.5 github binary](https://github.com/NixOS/nixpkgs/blob/392df0cf61d6d2ea4a370d266a32dad0eb61adda/pkgs/development/compilers/crystal/default.nix#L303)

I think the later are better to avoid compiler chains.
