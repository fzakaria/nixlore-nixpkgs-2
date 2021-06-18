From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Small port type changes
Date: Fri, 18 Jun 2021 15:57:02 +0000
Message-ID: <127370.rc654538277@nixpkgs.nixlore.dev>
In-Reply-To: <127370.patch.34b4df89939f@nixpkgs.nixlore.dev>
References: <127370@nixpkgs.nixlore.dev> <127370.patch.34b4df89939f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127370#discussion_r654538277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/subsonic.nix b/nixos/modules/services/misc/subsonic.nix
> @@ -37,7 +37,7 @@ let cfg = config.services.subsonic; in {
>        };
>  
>        httpsPort = mkOption {
> -        type = types.int;
> +        type = types.port;
>          default = 0;

Does this error now?
