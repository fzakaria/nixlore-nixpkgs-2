From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydeck: 0.7.1 -> 0.8.0
Date: Tue, 08 Aug 2023 14:42:04 +0000
Message-ID: <247508.rc1287229222@nixpkgs.nixlore.dev>
In-Reply-To: <247508.rc1285244856@nixpkgs.nixlore.dev>
References: <247508@nixpkgs.nixlore.dev> <247508.rc1285244856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247508#discussion_r1287229222
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,53 +1,59 @@
> [...]
> -
> -  nativeCheckInputs = [ pytestCheckHook pandas ];
> -
> -  # tries to start a jupyter server
> -  disabledTests = [ "test_nbconvert" ];
> +  nativeBuildInputs = [
> +    setuptools
> +  ];

I've added it.
