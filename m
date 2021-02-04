From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.osmpythontools: 0.2.8 -> 0.2.9
Date: Thu, 04 Feb 2021 09:00:26 +0000
Message-ID: <111847.rc570050975@nixpkgs.nixlore.dev>
In-Reply-To: <111847.patch.d92e046d3ec5@nixpkgs.nixlore.dev>
References: <111847@nixpkgs.nixlore.dev> <111847.patch.d92e046d3ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111847#discussion_r570050975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -13,14 +13,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mocnik-science";
> +    repo = "osm-python-tools";
> +    rev = "v${version}";
> +    sha256 = "1qpj03fgn8rmrg9a9vk7bw32k9hdy15g5p2q3a6q52ykpb78jdz5";
>    };
>  
> +  patches = [ ./remove-test-only-dependencies.patch ];

Is there an upsteam patch we can fetch?
