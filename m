From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 15:49:17 +0000
Message-ID: <192285.rc1048643393@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045149283@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045149283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048643393
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +        "-kernel inet_dist_listen_max ${toString cfg.dist.portMax}"
> +      ]}" \
> +      RELEASE_COOKIE="$(<"$RUNTIME_DIRECTORY/cookie")" \
> +      RELEASE_NAME="akkoma" \
> +        exec "${cfg.package}/bin/$(basename "$0")" "$@"
> +    '';
> +  } ''
> +    target="$out/bin/pleroma"

That’s a good idea. I’ll change it according to your suggestion.
