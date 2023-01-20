From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.40.3 -> 2.41.0
Date: Fri, 20 Jan 2023 14:33:22 +0000
Message-ID: <211569.rc1082619765@nixpkgs.nixlore.dev>
In-Reply-To: <211569.rc1081570454@nixpkgs.nixlore.dev>
References: <211569@nixpkgs.nixlore.dev> <211569.rc1081570454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211569#discussion_r1082619765
X-GitHub-Login: emhamm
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

oh, i missed that bit. Should be fixed now.
