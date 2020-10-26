From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 15:06:03 +0000
Message-ID: <101771.rc512032705@nixpkgs.nixlore.dev>
In-Reply-To: <101771.rc512030091@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.rc512030091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512032705
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
> +    license = with lib.licenses; [ 
> +      asl20
> +      mit
> +    ];

I don't think that is an improvement. Separate lines for list items helps with merge conflicts. Granted, they're unlikely here.
