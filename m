From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-iodine: 2019-11-05 -> 2022-07-28
Date: Fri, 09 Jun 2023 19:27:15 +0000
Message-ID: <227788.rc1224683193@nixpkgs.nixlore.dev>
In-Reply-To: <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
References: <227788@nixpkgs.nixlore.dev> <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227788#discussion_r1224683193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/iodine/default.nix b/pkgs/tools/networking/networkmanager/iodine/default.nix
> @@ -1,34 +1,33 @@
> [...]
> +    sha256 = "sha256-o8RI9re1MvXkc0UD3qq1d0sIKHMVDeK7gzbPiukI8wU=";
>    };
>  
>    patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/network-manager-iodine/-/commit/8ca3e0dca7d2543622e8d899445a1c348db490f4.diff";
> +      sha256 = "sha256-mG4Jv4pnYrithKkhWlp0x2iAGExlqqeGewA5jUX2w0M=";
> +    })

I am not sure why we need this patch
