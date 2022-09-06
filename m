From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exportarr: switch category
Date: Tue, 06 Sep 2022 12:30:20 +0000
Message-ID: <189983.rc963646198@nixpkgs.nixlore.dev>
In-Reply-To: <189983.rc963618003@nixpkgs.nixlore.dev>
References: <189983@nixpkgs.nixlore.dev> <189983.rc963618003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189983#discussion_r963646198
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/exportarr/default.nix b/pkgs/servers/monitoring/prometheus/exportarr/default.nix
> @@ -12,22 +12,22 @@ buildGoModule rec {
>      owner = "onedr0p";
>      repo = "exportarr";
>      rev = "v${version}";
> -    hash = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";
> +    sha256 = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";

I agree, but I'm currently hitting a [bug](https://github.com/Mic92/nix-update/issues/80#issuecomment-1237875667) with `nix-update`/`nix-prefetch` which breaks automatic updating if `hash` is specified instead of `sha256`. So, I decided to put `sha256` there.
