From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.40.3 -> 2.41.0
Date: Thu, 19 Jan 2023 17:09:24 +0000
Message-ID: <211569.rc1081570454@nixpkgs.nixlore.dev>
In-Reply-To: <211569.patch.bfac961c8cc6@nixpkgs.nixlore.dev>
References: <211569@nixpkgs.nixlore.dev> <211569.patch.bfac961c8cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211569#discussion_r1081570454
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -31,10 +31,10 @@
> [...]
> +  version = "2.41.0";
>    webUiStatic = fetchurl {
>      url = "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-web-ui-${version}.tar.gz";
> -    sha256 = "sha256-dvMts9uJNLSp8Qho+yKMLPTy/1c2RgfeEn3UQLIZNc4=";
> +    sha256 = "sha256-0EFeAuhQUu+4TCoHsWHTbWTGJLjS37POacP1K42sGqI=";
>    };
>  in
>  buildGoModule rec {

Right now, you only updated the package version and UI. Please, update the sha256 and vendorSha256 of buildGoModule as well. You can find an example https://github.com/NixOS/nixpkgs/commit/cdcfc6b2f0197f5802bab5b79db95fc96efccc44

Thank you!
