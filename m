From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 20:59:42 +0000
Message-ID: <201081.rc1022060371@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974567@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022060371
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cargoSha256 = "sha256-0hPY1+ZlJZfqnWZ+GX1IkhsjU0J0CjrRkegA1DD2yC4=";
> +
> +  postPatch = ''
> +    sed -i -e s,/usr/share,$out/share, daemon/src/config.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/daemon.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/ctrl_anime.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/user_config.rs
> +    sed -i -e s,/usr/share,$out/share, rog-control-center/src/main.rs

Done
