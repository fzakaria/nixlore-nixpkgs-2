From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.vld: init at 0.18.0
Date: Wed, 16 Aug 2023 10:54:20 +0000
Message-ID: <249510.rc1295722255@nixpkgs.nixlore.dev>
In-Reply-To: <249510.patch.f17751d00d0d@nixpkgs.nixlore.dev>
References: <249510@nixpkgs.nixlore.dev> <249510.patch.f17751d00d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249510#discussion_r1295722255
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    hash = "sha256-1xMStPM3Z5qIkrRGfCKcYT6UdF1j150nt7IleirjdBM=";
> +  };
> +
> +  # Tests relies on PHP 7.0
> +  doCheck = false;
> +
> +  meta = with lib; {

I think we can remove the `with lib;` and sort alphabetically the `meta` attributes.
