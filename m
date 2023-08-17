From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] win-pvdrivers: unstable-2015-07-01 -> unstable-2023-08-17, win-signed-gplpv-drivers: remove
Date: Thu, 17 Aug 2023 10:47:00 +0000
Message-ID: <249701.rc1297046966@nixpkgs.nixlore.dev>
In-Reply-To: <249701.patch.631a8018f81b@nixpkgs.nixlore.dev>
References: <249701@nixpkgs.nixlore.dev> <249701.patch.631a8018f81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249701#discussion_r1297046966
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-pvdrivers/default.nix b/pkgs/applications/virtualization/driver/win-pvdrivers/default.nix
> @@ -1,31 +1,75 @@
> [...]
> +    }
> +    {
> +      name = "xenvif";
> +      url = "https://web.archive.org/web/20230817071225if_/https://xenbits.xenproject.org/pvdrivers/win/xenvif.tar";
> +      hash = "sha256-R8G5vG6Q4g0/UkA2oxcc9/jaHZQYb+u64NShCNt7s7U=";
> +    }
> +    {
> +      name = "xenxkbd";

these `name` fields seem unused
