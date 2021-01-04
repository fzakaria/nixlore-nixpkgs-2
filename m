From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: unstable-2019-11-15 -> unstable-2020-11-29
Date: Mon, 04 Jan 2021 00:22:55 +0000
Message-ID: <108351.rc551074439@nixpkgs.nixlore.dev>
In-Reply-To: <108351.patch.bce6d7acfe75@nixpkgs.nixlore.dev>
References: <108351@nixpkgs.nixlore.dev> <108351.patch.bce6d7acfe75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108351#discussion_r551074439
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -45,27 +49,42 @@ in
> [...]
> +    gtest
> +    libbfd
> +    libcap
> +    libdwarf
>      libGL
> +    lxc
> +    mesa
> +    pkgconfig

`pkgconfig` -> `pkg-config`.
