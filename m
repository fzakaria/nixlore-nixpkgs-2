From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Tue, 15 Nov 2022 20:10:56 +0000
Message-ID: <198529.rc1023215996@nixpkgs.nixlore.dev>
In-Reply-To: <198529.rc1020813538@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev> <198529.rc1020813538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#discussion_r1023215996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -449,6 +449,24 @@ in
> [...]
> +          If vhosts do not specify listen.port, use these ports for HTTP by default.
> +        '';
> +      };
> +
> +      defaultSSLListenPort = mkOption {
> +        type = types.port;
> +        default = 443;
> +        example = 443;

My point was that the example should not repeat the default.
