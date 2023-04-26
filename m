From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Wed, 26 Apr 2023 19:45:36 +0000
Message-ID: <226181.rc1178323148@nixpkgs.nixlore.dev>
In-Reply-To: <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1178323148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +    repo = "client";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-39tpvzlTy3KRxg8DzCQW2VnsaLqJ+dNQRur2TqRZytE=";
>    };
>  
>    nativeBuildInputs = [ pkg-config cmake extra-cmake-modules ];
> -  buildInputs = [ qtbase qtkeychain sqlite libsecret ];
> +  buildInputs = [ qtbase qttools qtkeychain sqlite libsecret libregraph ];

qttools goes to nativeBuildInputs
