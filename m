From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 20:00:46 +0000
Message-ID: <175000.rc1100617895@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1100610790@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1100610790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100617895
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +          fi
> +        ''}
> +
> +        mkdir -m 0700 -p ${cfg.dataDir}
> +
> +        # Install plugins
> +        ln -sfT ${cfg.package}/lib ${cfg.dataDir}/lib
> +        ln -sfT ${cfg.package}/modules ${cfg.dataDir}/modules

Do you have an example for me? like other service as reference what you mean :)
