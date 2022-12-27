From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: listen on localhost by default (again)
Date: Tue, 27 Dec 2022 04:12:55 +0000
Message-ID: <207913.rc1057429236@nixpkgs.nixlore.dev>
In-Reply-To: <207913.patch.7e0588b2fba3@nixpkgs.nixlore.dev>
References: <207913@nixpkgs.nixlore.dev> <207913.patch.7e0588b2fba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207913#discussion_r1057429236
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -364,9 +364,15 @@ in {
> [...]
> -              default = "";
>                type = types.str;
> +              default = "127.0.0.1";
> +              description = lib.mdDoc ''
> +                Listening address.
> +
> +                ::: {.note}
> +                This setting intentionally varies from upstreams default to be a bit securer by default.

more secure
