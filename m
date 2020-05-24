From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 07:14:22 +0000
Message-ID: <88669.rc429607072@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429540602@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429540602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429607072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -498,7 +498,7 @@ sub in {
>      my $console_width = $1, my $console_height = $2;
>      if ($console_width > 1920) {
>          push @attrs, "# High-DPI console";
> -        push @attrs, 'console.font = lib.mkDefault "${pkgs.terminus_font}/share/consolefonts/ter-u28n.psf.gz";';
> +        push @attrs, 'console.font = lib.mkDefault "latarcyrheb-sun32";';

will switch.
