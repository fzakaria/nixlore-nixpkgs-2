From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sun, 08 Aug 2021 16:23:03 +0000
Message-ID: <132974.rc684798182@nixpkgs.nixlore.dev>
In-Reply-To: <132974.patch.86296623c678@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.patch.86296623c678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684798182
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -0,0 +1,79 @@
> [...]
> +        Whether to enable isso, a commenting server similar to Disqus.
> +
> +        Note: The application's author suppose to run isso behind a reverse proxy.
> +        The embedded solution offered by NixOS is also only suitable for small installations
> +        below 20 requests per second.
> +      '';
> +
> +      user = mkOption {

Using `DynamicUser` so please drop this option.
