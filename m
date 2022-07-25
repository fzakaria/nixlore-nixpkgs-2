From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.2 -> 0.1.5
Date: Mon, 25 Jul 2022 19:07:25 +0000
Message-ID: <182854.rc929209900@nixpkgs.nixlore.dev>
In-Reply-To: <182854.patch.a6467f01e203@nixpkgs.nixlore.dev>
References: <182854@nixpkgs.nixlore.dev> <182854.patch.a6467f01e203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182854#discussion_r929209900
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -4,25 +4,31 @@ let
> [...]
>      x86_64-linux = {
>        arch = "x64";
>        shortName = "linux";
> -      sha256 = "sha256-Xjm+1wkAsC5Mn6Fm4MRdGyL4gpw2L++N0nKo7ofXLXs=";
> +      sha256 = "sha256-UkotflHd2keGeZVSrhwYq45hc7sw8VjybK6Jmn508i8=";
>      };
>    };
> -  dist = dists.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");

Why remove the throw? Its a pretty common pattern with this kind of dist selection
