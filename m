From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 08:10:51 +0000
Message-ID: <146795.rc775119341@nixpkgs.nixlore.dev>
In-Reply-To: <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775119341
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,46 @@
> [...]
> +          "CAP_DAC_OVERRIDE"
> +          "CAP_NET_ADMIN"
> +        ];
> +
> +        BindPaths = [
> +          "/etc"
> +          "/run"
> +          "/var"

Does it need write access to `/etc` and the whole `/var`?
