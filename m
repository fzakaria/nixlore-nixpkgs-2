From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.http_proxy_connect_module: 2020.07.24 -> 2021-11-19
Date: Mon, 14 Aug 2023 16:02:06 +0000
Message-ID: <157731.rc1293674576@nixpkgs.nixlore.dev>
In-Reply-To: <157731.patch.1851f7f5b5b6@nixpkgs.nixlore.dev>
References: <157731@nixpkgs.nixlore.dev> <157731.patch.1851f7f5b5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157731#discussion_r1293674576
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -7,8 +7,8 @@ let
>        name = "http_proxy_connect_module_generic";
>        owner = "chobits";
>        repo = "ngx_http_proxy_connect_module";
> -      rev = "96ae4e06381f821218f368ad0ba964f87cbe0266";
> -      sha256 = "1nc7z31i7x9dzp67kzgvs34hs6ps749y26wcpi3wf5mm63i803rh";
> +      rev = "6dce7204426255f3fde5ec7a71a43454c6e9ca84";

Upstream now has some tags. Can we switch to that ? https://github.com/chobits/ngx_http_proxy_connect_module/releases
