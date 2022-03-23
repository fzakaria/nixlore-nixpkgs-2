From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean2: 2017-07-22 -> 2018-10-01, unbreak
Date: Wed, 23 Mar 2022 12:32:53 +0000
Message-ID: <164779.rc833207234@nixpkgs.nixlore.dev>
In-Reply-To: <164779.rc832895637@nixpkgs.nixlore.dev>
References: <164779@nixpkgs.nixlore.dev> <164779.rc832895637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164779#discussion_r833207234
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/lean2/default.nix b/pkgs/applications/science/logic/lean2/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +    rev    = "8072fdf9a0b31abb9d43ab894d7a858639e20ed7";
> +    sha256 = "12bscgihdgvaq5xi0hqf5r4w386zxm3nkx1n150lv5smhg8ga3gg";
>    };
>  
> +  patches = [
> +    # https://github.com/leanprover/lean2/pull/13
> +    ./compilation-fix.patch
> +  ];

Updated. Since my PR is still open, I might need to update the hash if upstream requests changes, but I can do that.
