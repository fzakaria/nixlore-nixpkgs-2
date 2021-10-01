From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: switch to rfc42 style settings
Date: Fri, 01 Oct 2021 09:55:16 +0000
Message-ID: <140096.rc720112029@nixpkgs.nixlore.dev>
In-Reply-To: <140096.patch.33b7bd2675b8@nixpkgs.nixlore.dev>
References: <140096@nixpkgs.nixlore.dev> <140096.patch.33b7bd2675b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140096#discussion_r720112029
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -105,6 +107,15 @@ in
>          type = types.bool;
>        };
>  
> +      settings = mkOption {
> +        type = settingsFormat.type;
> +        default = { };
> +        description = ''
> +          Options passed to the gdm daemon

Missing period.
