From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Mon, 31 Oct 2022 21:30:01 +0000
Message-ID: <196290.rc1009889299@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc1008905164@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc1008905164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1009889299
X-GitHub-Login: anoadragon453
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

Sure, you can see it at https://gist.github.com/anoadragon453/b4cafdeb3e32e926c8c3375394b79e1e.
