From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sun, 02 Oct 2022 20:43:49 +0000
Message-ID: <191231.rc985294179@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc985135432@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc985135432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r985294179
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,447 @@
> [...]
> +    getSubOptions = prefix: prefix ++ [ "_secret" ];
> +    nestedTypes = {
> +      _secret = types.str;
> +    };
> +  };
> +
> +  toJsonSec =
> +    let toJsonSec' = {}@args: v: with builtins;

Corrected.
