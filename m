From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Mon, 28 Sep 2020 12:07:18 +0000
Message-ID: <98998.rc495888754@nixpkgs.nixlore.dev>
In-Reply-To: <98998.rc495864582@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev> <98998.rc495864582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#discussion_r495888754
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18580,8 +18580,22 @@ in
> [...]
> +      withCryptsetup = false;
> +      cryptsetup = null;
> +      lvm2 = null;
> +    };
> +
>  
> -  udev = systemd; # TODO: move to aliases.nix
> +  udev = systemdMinimal; # TODO: move to aliases.nix

That todo is not from me. If we don't change it now, will somebody remember to change it? Should I change the TODO to change to systemdMinimal?
