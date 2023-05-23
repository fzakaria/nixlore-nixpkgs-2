From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 23 May 2023 03:52:16 +0000
Message-ID: <227333.rc1201483500@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1195063054@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1195063054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1201483500
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub
> +    {
> +      owner = "open-telemetry";
> +      repo = "opentelemetry-python";
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-IuomrzaXCUAjTArjL+acXIzZ8VgSh0KsVTyiBaXbcdA=";
> +      sparseCheckout = [ "/${pname}" ];
> +    } + "/${pname}";

Thanks. I formatted all these with `nixpkgs-fmt`. But I will change to match your suggestion.
