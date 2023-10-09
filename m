From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Mon, 09 Oct 2023 22:53:40 +0000
Message-ID: <258834.rc1350935380@nixpkgs.nixlore.dev>
In-Reply-To: <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev> <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1350935380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/int-representations.nix b/lib/int-representations.nix
> @@ -0,0 +1,112 @@
> [...]
> +     Type: mkLookupTable :: list -> attrs
> +
> +     Example:
> +      mkLookupTable [ "a" "b" "c" ]
> +      => {a = 0; b = 1; c = 2; }
> +  */
> +  mkLookupTable =
> +    # List of symbols of the base alphabet. Base number is inferred from the size. Can also be the name of the base as string such as 'bin' or 'hex'.

Too long. 80-column limit, please
