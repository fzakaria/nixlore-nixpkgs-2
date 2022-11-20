From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 20 Nov 2022 07:49:29 +0000
Message-ID: <181787.rc1027241864@nixpkgs.nixlore.dev>
In-Reply-To: <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1027241864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18777,6 +18776,18 @@ with pkgs;
> [...]
>  
> +  fbthrift = callPackage ../development/libraries/fbthrift { };
> +
> +  fb303 = callPackage ../development/libraries/fb303 { };
> +
> +  edencommon = callPackage ../development/libraries/edencommon { };
> +
> +  fizz = callPackage ../development/libraries/fizz { };

We don't really sort all-packages that much but libraries should be near libraries and not applications.
