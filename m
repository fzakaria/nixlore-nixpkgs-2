From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-cash: 4.2.0 -> 4.2.4 and fix build
Date: Wed, 07 Apr 2021 13:53:22 +0000
Message-ID: <118723.rc608675756@nixpkgs.nixlore.dev>
In-Reply-To: <118723.patch.ed190bc8158c@nixpkgs.nixlore.dev>
References: <118723@nixpkgs.nixlore.dev> <118723.patch.ed190bc8158c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118723#discussion_r608675756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
> @@ -3,35 +3,45 @@
> [...]
> +    # requirements-hw
> +    cython
>      trezor
> +    keepkey
>      btchip
> +    hidapi
> +    pyscard
> +    #pysatochip

What up with this?
