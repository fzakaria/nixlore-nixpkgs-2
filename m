From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:22:51 +0000
Message-ID: <261006.rc1359302435@nixpkgs.nixlore.dev>
In-Reply-To: <261006.rc1359294054@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.rc1359294054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359302435
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  npmDepsHash = "sha256-X4/7N+l92CfTfD3XXifRd5G0oxGWvIUl8CG+foAyShc=";
> +  npmFlags = [ "--legacy-peer-deps" ];
> +  makeCacheWritable = true;
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +  # this is consistent with other nixpkgs electron packages and upstream, as far as I am aware
> +  # yes, upstream really packages it as "vesktop" but uses "vencorddesktop" file names

The project used to be called Vencord Desktop before it got renamed to Vesktop. I am sure sooner or later, the package on the AUR will be renamed/merged into `vesktop`
