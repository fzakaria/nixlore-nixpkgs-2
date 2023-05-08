From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Mon, 08 May 2023 18:52:10 +0000
Message-ID: <215158.rc1187780262@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1187780262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/vms.nix b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
> @@ -0,0 +1,56 @@
> [...]
> +        TARGET_ARCH="-m64"
> +      )'';
> +      configureFlags = [
> +        "--with-vmversion=5.0"
> +        "--with-src=src/spur64.cog.newspeak"
> +        "--without-vm-display-fbdev"
> +        "--without-npsqueak"
> +      ];

I don't know what this is, but I think I don't think it is compatible with Squeak images, if that is the case then it should be renamed with `--with-scriptname=`.
