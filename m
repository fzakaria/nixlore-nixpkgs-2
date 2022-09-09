From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.6 -> 0.1.11
Date: Fri, 09 Sep 2022 23:11:42 +0000
Message-ID: <190479.rc967534013@nixpkgs.nixlore.dev>
In-Reply-To: <190479.patch.8fef18c4b7ea@nixpkgs.nixlore.dev>
References: <190479@nixpkgs.nixlore.dev> <190479.patch.8fef18c4b7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190479#discussion_r967534013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -4,40 +4,43 @@ let
> [...]
> -  version = "0.1.6";
> +  version = "0.1.11";
>    pname = "bun";
>  
>    src = fetchurl {
> -    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-${dist.shortName}-${dist.arch}.zip";
> +    url =
> +      "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-${dist.shortName}-${dist.arch}.zip";

... and this ...
