From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.0.0 -> 1.0.1
Date: Wed, 13 Sep 2023 13:49:44 +0000
Message-ID: <254873.rc1324547736@nixpkgs.nixlore.dev>
In-Reply-To: <254873.patch.c636fe7908e2@nixpkgs.nixlore.dev>
References: <254873@nixpkgs.nixlore.dev> <254873.patch.c636fe7908e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254873#discussion_r1324547736
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -35,19 +35,19 @@ stdenvNoCC.mkDerivation rec {
> [...]
>          url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
> -        hash = "sha256-Bd8KL1IbWBRiMZq4YPhNLdhBOqRReCFeUPAilLfk0TM=";
> +        hash = "sha256-6qSq/mR+f8wlrMwHqNEZhStULISmVidetR3LGwPYfv8=";
>        };
>        "aarch64-linux" = fetchurl {
>          url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
> -        hash = "sha256-CHOiQ47wXjkFyJG9ElE9gBpmWpylMEUf6c+Sm+YCpGc=";
> +        hash = "sha256-e9YRMyBev3rLDEGJVp5LfTVa8kfHAuBKY0k7a2EDkmw=";

```suggestion
        hash = "sha256-EEcKoaaC0KnaAfUqd5QNYpTeArY3ia38l5dkZCooZuw=";
```
