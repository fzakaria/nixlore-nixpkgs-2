From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Tue, 28 Mar 2023 20:14:02 +0000
Message-ID: <223085.rc1151106600@nixpkgs.nixlore.dev>
In-Reply-To: <223085.rc1150578294@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.rc1150578294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1151106600
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -296,6 +296,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - Enabling global redirect in `services.nginx.virtualHosts` now allows one to add exceptions with the `locations` option.
> 
> +- A new option `proxyCachePath` has been added to `services.nginx`. Learn more about proxy_cache_path: <http://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_cache_path>.

Fixed!
