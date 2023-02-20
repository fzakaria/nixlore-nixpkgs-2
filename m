From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Mon, 20 Feb 2023 20:44:51 +0000
Message-ID: <205463.rc1112306927@nixpkgs.nixlore.dev>
In-Reply-To: <205463.rc1112242410@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev> <205463.rc1112242410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#discussion_r1112306927
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -325,6 +323,9 @@ stdenv.mkDerivation rec {
>      # chance that TBB would continue using old font files.
>      rm -rf "\$HOME/.cache/fontconfig"
>  
> +    # Workaround a bug in 12.0.X that Tor directories are not cleaned up and tor gets confused where its socket is

Currently, there isn't any.
