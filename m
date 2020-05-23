From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sat, 23 May 2020 12:12:18 +0000
Message-ID: <88669.rc429540602@nixpkgs.nixlore.dev>
In-Reply-To: <88669.patch.435340ed58ac@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.patch.435340ed58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429540602
X-GitHub-Login: symphorien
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

How about enabling the high-dpi support option introduced in this PR ?
