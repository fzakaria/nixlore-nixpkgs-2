From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Thu, 11 Aug 2022 22:18:39 +0000
Message-ID: <185838.rc943983954@nixpkgs.nixlore.dev>
In-Reply-To: <185838.rc943879402@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev> <185838.rc943879402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#discussion_r943983954
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ./fix_cached_property.patch
> +  ];
> +
> +  nativeBuildInputs  = [
> +    poetry
> +  ];
> +
> +  propagatedBuildInputs  = [

Fixed.
