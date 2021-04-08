From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add package option
Date: Thu, 08 Apr 2021 21:08:01 +0000
Message-ID: <115658.rc610106787@nixpkgs.nixlore.dev>
In-Reply-To: <115658.rc610103331@nixpkgs.nixlore.dev>
References: <115658@nixpkgs.nixlore.dev> <115658.rc610103331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115658#discussion_r610106787
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -46,6 +46,14 @@ in {
>        '';
>      };
>  
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.libvirt;

Done.
