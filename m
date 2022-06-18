From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeronet-conservancy: 0.7.5 -> 0.7.6, add nixos test
Date: Sat, 18 Jun 2022 19:41:28 +0000
Message-ID: <177174.rc901009249@nixpkgs.nixlore.dev>
In-Reply-To: <177174.patch.3cfdd35ff6f3@nixpkgs.nixlore.dev>
References: <177174@nixpkgs.nixlore.dev> <177174.patch.3cfdd35ff6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177174#discussion_r901009249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zeronet-conservancy.nix b/nixos/tests/zeronet-conservancy.nix
> @@ -0,0 +1,24 @@
> [...]
> +    services.zeronet = {
> +      enable = true;
> +      package = pkgs.zeronet-conservancy;
> +    };
> +  };
> +
> +  testScript = let
> +    port = 43110;

Can we get this from the service?
