From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: add VOD-related modules from Kaltura
Date: Mon, 04 Jan 2021 17:02:48 +0000
Message-ID: <108406.rc551444776@nixpkgs.nixlore.dev>
In-Reply-To: <108406.rc551443499@nixpkgs.nixlore.dev>
References: <108406@nixpkgs.nixlore.dev> <108406.rc551443499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108406#discussion_r551444776
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -462,6 +484,17 @@ in
> [...]
>    };
>  
> +  vod = {
> +    src = fetchFromGitHub {
> +      name = "vod";
> +      owner = "kaltura";
> +      repo = "nginx-vod-module";
> +      rev = "e46079f51282d5a378e6911714b5f3a533bb7700";

Unfortunately they didn't release one with recent bugfixes such as https://github.com/kaltura/nginx-vod-module/commit/a5c6825c9ae595d81c143515d3c02e2202abaebe.
