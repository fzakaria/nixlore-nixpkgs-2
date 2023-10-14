From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:17:26 +0000
Message-ID: <261006.rc1359294054@nixpkgs.nixlore.dev>
In-Reply-To: <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359294054
X-GitHub-Login: fee1-dead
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

I went to the releases tab and it looks like the linux files are packaged under `vencorddesktop`. I personally think we should follow [AUR](https://aur.archlinux.org/packages/vencord-desktop-git) and call it `vencord-desktop`.
