From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 22 Sep 2022 18:11:40 +0000
Message-ID: <161278.rc977953556@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc954238832@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc954238832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r977953556
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      units = [ demo-service demo-socket ];
> +  }
> +*/
> +{
> +  # The name and version of the portable service. The resulting image will be
> +  # created in result/$name_$version.raw
> +  name
> +, version ? "dev"

ok. removed that. `version` is mandatory now.
