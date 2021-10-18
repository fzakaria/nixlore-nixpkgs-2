From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: refactor module
Date: Mon, 18 Oct 2021 20:04:26 +0000
Message-ID: <142032.rc731276989@nixpkgs.nixlore.dev>
In-Reply-To: <142032.rc731253654@nixpkgs.nixlore.dev>
References: <142032@nixpkgs.nixlore.dev> <142032.rc731253654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142032#discussion_r731276989
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -166,6 +222,13 @@ in {
> [...]
>  
> +    qemu = mkOption {
> +      type = qemuModule;
> +      default = { };
> +      description = ''
> +        QEMU related options.
> +      '';
> +    };

Also I can't refer to all suboptions as `virtualisation.libvirtd.qemu` anymore.
