From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 21 May 2023 14:39:56 +0000
Message-ID: <215158.rc1199778903@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1199724175@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1199724175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1199778903
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +          "--with-vmversion=5.0"
> +          "--with-src=src/spur64.cog.newspeak"
> +          "--without-vm-display-fbdev"
> +          "--without-npsqueak"
> +        ];
> +      };
> +
> +      "squeak.cog.spur" = buildVM {

Thanks for catching that one.
