From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Sat, 09 Jul 2022 22:54:35 +0000
Message-ID: <177579.rc917316461@nixpkgs.nixlore.dev>
In-Reply-To: <177579.rc917314241@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.rc917314241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r917316461
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,106 @@
> [...]
> +    zlib
> +    dejagnu
> +    sourceHighlight
> +    python3
> +    elfutils
> +    guile
> +    glibc
> +  ];

I'll sort them, but I'm pretty sure all of them are required.
