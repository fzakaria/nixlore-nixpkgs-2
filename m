From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Fri, 07 May 2021 08:37:38 +0000
Message-ID: <121400.c834175558@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-834175558
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tailscale 1.8 requires Go 1.16, which I suspect isn't backported to 20.09 - or at least is not whatever we pick as the build dependency.
> 
> We did backport Go 1.16 to release 20.09 you just have to pin tailscale to use it. https://github.com/NixOS/nixpkgs/blob/release-20.09/pkgs/development/compilers/go/1.16.nix

Thanks. Building it with Go 1.16 indeed fixes the build. I'm giving this a spin on my stable box right now.
