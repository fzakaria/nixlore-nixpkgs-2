From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 5.8.0 -> 5.9.0
Date: Mon, 02 Nov 2020 15:31:58 +0000
Message-ID: <102475.rc516053511@nixpkgs.nixlore.dev>
In-Reply-To: <102475.patch.084ec06860ad@nixpkgs.nixlore.dev>
References: <102475@nixpkgs.nixlore.dev> <102475.patch.084ec06860ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102475#discussion_r516053511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
> @@ -5,19 +5,19 @@
> [...]
> -    sha256 = "0vk4vickrpahdhl3zazr2qn2bf99v5549ncirjpwiy4h0a4izkfg";
> +    sha256 = "1kys6dmhrl43iaq95n5sh02p39d7bq8i5y672qrzgwnwpjaaqpd2";
>    };
>  
>    preConfigure = ''
>      # Don't try to create /var/lib/arpd:
>      sed -e '/ARPDDIR/d' -i Makefile
>      # TODO: Drop temporary version fix for 5.8 (53159d81) once 5.9 is out:

This todo needs to be addressed and the merge conflict.
