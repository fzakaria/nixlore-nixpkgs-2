From: "Abdiramen" <Abdiramen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.0.0 -> 1.0.1
Date: Wed, 13 Sep 2023 14:51:24 +0000
Message-ID: <254873.rc1324639590@nixpkgs.nixlore.dev>
In-Reply-To: <254873.rc1324548257@nixpkgs.nixlore.dev>
References: <254873@nixpkgs.nixlore.dev> <254873.rc1324548257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254873#discussion_r1324639590
X-GitHub-Login: Abdiramen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -35,19 +35,19 @@ stdenvNoCC.mkDerivation rec {
> [...]
>          url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
> -        hash = "sha256-CHOiQ47wXjkFyJG9ElE9gBpmWpylMEUf6c+Sm+YCpGc=";
> +        hash = "sha256-e9YRMyBev3rLDEGJVp5LfTVa8kfHAuBKY0k7a2EDkmw=";
>        };
>        "x86_64-darwin" = fetchurl {
>          url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64.zip";
> -        hash = "sha256-0AT58hjawS60q5YAQd/upVz0vOIs11JM+lc3c1mGyOE=";
> +        hash = "sha256-vR2+4kuTlzowGTarQZj2WEpINxzoo55Ygg0vKjX1rPs=";

updated here: https://github.com/NixOS/nixpkgs/pull/254873/commits/a57315eed02fda5e5c0a3139fe6ab5beb438a11f
