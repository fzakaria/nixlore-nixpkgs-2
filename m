From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia_x11: 2020.06
Date: Wed, 24 Jun 2020 22:40:58 +0000
Message-ID: <91445.rc445210847@nixpkgs.nixlore.dev>
In-Reply-To: <91445.patch.f50bcf2781ed@nixpkgs.nixlore.dev>
References: <91445@nixpkgs.nixlore.dev> <91445.patch.f50bcf2781ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91445#discussion_r445210847
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -30,7 +30,12 @@ rec {
>      else legacy_390;
>  
>    # No active beta right now
> -  beta = stable;
> +  beta = generic {
> +    version = "450.51";
> +    sha256_64bit = "17pam9737jx9vvczma5rafa0rihprccmfz84clb1y4nhbay5alf2";

I think, this doesn't evaluate on i686-linux.
