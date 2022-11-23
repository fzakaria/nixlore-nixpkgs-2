From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Wed, 23 Nov 2022 02:51:25 +0000
Message-ID: <201579.rc1029981166@nixpkgs.nixlore.dev>
In-Reply-To: <201579.rc1026987696@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.rc1026987696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1029981166
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/asphyxia-core/default.nix b/pkgs/games/asphyxia-core/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # [...]
> +    # PRELUDE_POSITION = '1234                  ' | 0
> +    # ^-----20-chars-----^^------22-chars------^
> +    # ^-- grep points here
> +    #
> +    # var_* are as described above
> +    # shift_by seems to be safe so long as all patchelf adjustments occur
> +    # before any locations pointed to by hardcoded offsets

wish i could :(
