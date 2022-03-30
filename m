From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_1password{,-gui}: cleanup
Date: Wed, 30 Mar 2022 13:04:35 +0000
Message-ID: <166338.rc838519044@nixpkgs.nixlore.dev>
In-Reply-To: <166338.patch.6e6558711ffe@nixpkgs.nixlore.dev>
References: <166338@nixpkgs.nixlore.dev> <166338.patch.6e6558711ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166338#discussion_r838519044
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -3,28 +3,31 @@
> [...]
>          description = ''
> -          A list of users who should be able to integrate 1Password with polkit-based authentication mechanisms. By default, no users will have such access.
> -          '';
> +          A list of users who should be able to integrate 1Password with polkit-based authentication mechanisms.
> +        '';
>        };
>  
>        package = mkOption {

could even use `mkPackageOption` and avoid all that boilerplate
