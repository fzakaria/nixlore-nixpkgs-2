From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Mon, 31 Oct 2022 20:25:05 +0000
Message-ID: <196290.rc1009839680@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc1008905164@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc1008905164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1009839680
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -56,20 +58,39 @@
> [...]
> +  };
> +
> +  bundledContent = fetchzip {
> +    url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
> +    hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
> +    # archive does not contain a single folder at the root
> +    stripRoot = false;
>    };

@anoadragon453 Could you post (a link to) the full error?
Run ``nix log /nix/store/bixsrrnilbcnx69lj6p8aks0w33pwjzd-ardour-7.0.drv``.
