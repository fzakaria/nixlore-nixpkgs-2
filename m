From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] honk: 0.9.91 -> 1.0.0
Date: Sat, 19 Aug 2023 10:16:02 +0000
Message-ID: <250132.rc1299167510@nixpkgs.nixlore.dev>
In-Reply-To: <250132.rc1299159112@nixpkgs.nixlore.dev>
References: <250132@nixpkgs.nixlore.dev> <250132.rc1299159112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250132#discussion_r1299167510
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -1,21 +1,32 @@
> [...]
> +  ];
> +
>    subPackages = [ "." ];
>  
>    postPatch = ''
> -    substituteInPlace honk.go --replace \
> +    substituteInPlace main.go --replace \
>        "var viewDir = \".\"" \

That's actually possible to add the `-viewdir` parameter to honk. This is just to have something working out of the box without adding any extra argument.
