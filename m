From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 01:54:43 +0000
Message-ID: <119132.rc619925506@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r619925506
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +      ":tzdata".":data_dir" = "/var/lib/mobilizon/tzdata/";
> +    };
> +
> +    # This somewhat follows upstream's systemd service here:
> +    # https://framagit.org/framasoft/mobilizon/-/blob/master/support/systemd/mobilizon.service
> +    systemd.services.mobilizon = {
> +      description = "Mobilizon federated organization and mobilization platform";
> +

I think you need requires and after here, with postgres.service
