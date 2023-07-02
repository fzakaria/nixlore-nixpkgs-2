From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Sun, 02 Jul 2023 11:55:48 +0000
Message-ID: <237972.rc1249467590@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1235039339@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1235039339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1249467590
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/windows10-icons/default.nix b/pkgs/data/icons/windows10-icons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "windows10-icons";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/B00merang-Artwork/Windows-10/archive/refs/tags/${finalAttrs.version}.tar.gz";
> +    hash = "sha256-ZGuLyOBNOANIicqs7zhGy2ZVmV8YBdh7P/e8Cykkmq4=";
> +  };

I've no idea how that slipped me! :) Thank you, I'll make the change.
