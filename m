From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 01 Nov 2022 07:08:13 +0000
Message-ID: <198314.rc1010142505@nixpkgs.nixlore.dev>
In-Reply-To: <198314.rc1008935774@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.rc1008935774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1010142505
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -689,6 +693,71 @@ in
> [...]
> +
> +            levels = mkOption {
> +              type = types.str;
> +              default = "1:2";
> +              example = "1:2:2";
> +              description = lib.mdDoc ''
> +                The levels parameter defines hierarchy levels of a cache: from 1 to 3,
> +                each level accepts values 1 or 2.

Update
