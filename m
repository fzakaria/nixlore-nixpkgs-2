From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Thu, 03 Sep 2020 16:52:52 +0000
Message-ID: <96697.rc483121921@nixpkgs.nixlore.dev>
In-Reply-To: <96697.rc482984911@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.rc482984911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r483121921
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
> @@ -21,27 +25,42 @@ in
> [...]
> +          <filename>/run/current-system/sw/share/X11/fonts</filename>.
>          '';
>        };
> 
> -    };
> +      decompressFonts = mkOption {
> +        type = types.bool;
> +        default = false;

done
