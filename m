From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 13:15:36 +0000
Message-ID: <119132.rc961668268@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961073192@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961073192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961668268
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/js.nix b/pkgs/servers/mobilizon/js.nix
> @@ -0,0 +1,37 @@
> [...]
> +    patches = [
> +      ./set-interval.patch
> +    ];
> +  };
> +
> +  # redundant?
> +  yarnFlags = [ "--offline" ];
> +

Done, checked that it still builds.
