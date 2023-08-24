From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 16:57:59 +0000
Message-ID: <250753.rc1304622470@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304622470
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> +    rev = "a5f533d7b864a4d8f0dd7c9aaad5ff06018c4867";
> +    sha256 = "sha256-AWzhsrDXyZrQN2bd0Ng/XlE8v02x7QWTiFTyaAuRXSw=";
> +  };
> +  spdlog = fetchFromGitHub {
> +    owner = "gabime";
> +    repo = "spdlog";
> +    rev = "v1.9.2";
> +    hash = "sha256-GSUdHtvV/97RyDKy8i+ticnSlQCubGGWHg4Oo+YAr8Y=";

A comment explaining why `cp -rf` over https://search.nixos.org/packages?show=spdlog&
