From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: Webserver Caddy default SSL support
Date: Fri, 21 Jul 2023 15:44:15 +0000
Message-ID: <195097.rc1270826604@nixpkgs.nixlore.dev>
In-Reply-To: <195097.patch.e185a4dac597@nixpkgs.nixlore.dev>
References: <195097@nixpkgs.nixlore.dev> <195097.patch.e185a4dac597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195097#discussion_r1270826604
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -299,6 +299,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        startLimitIntervalSec = 14400;
>        startLimitBurst = 10;
> +      path = [ pkgs.nssTools ];

why is this needed?
