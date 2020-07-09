From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: 1.3.0 -> 1.6.0
Date: Thu, 09 Jul 2020 09:22:08 +0000
Message-ID: <92696.rc452083113@nixpkgs.nixlore.dev>
In-Reply-To: <92696.rc452079759@nixpkgs.nixlore.dev>
References: <92696@nixpkgs.nixlore.dev> <92696.rc452079759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92696#discussion_r452083113
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytestCheckHook
> +  ];
> +
> +  disabled = !isPy3k;
> +
> +  pytestFlagsArray = [ "-o cache_dir=/tmp" ];

fixed.
