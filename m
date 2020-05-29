From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: include libc.musl-$arch
Date: Fri, 29 May 2020 04:12:45 +0000
Message-ID: <89112.rc432245917@nixpkgs.nixlore.dev>
In-Reply-To: <89112.patch.107f7ba0263d@nixpkgs.nixlore.dev>
References: <89112@nixpkgs.nixlore.dev> <89112.patch.107f7ba0263d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89112#discussion_r432245917
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -26,6 +26,12 @@ let
>      sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
>    };
>  
> +  arch = if stdenv.hostPlatform.system == "x86_64-linux"

Is there an easy way to tell if this is 64 bit or 32 bit?
