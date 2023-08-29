From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport 250648 to release 23.05
Date: Tue, 29 Aug 2023 01:20:59 +0000
Message-ID: <252029.rc1308099185@nixpkgs.nixlore.dev>
In-Reply-To: <252029.patch.544d32847dc0@nixpkgs.nixlore.dev>
References: <252029@nixpkgs.nixlore.dev> <252029.patch.544d32847dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252029#discussion_r1308099185
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26312,7 +26312,9 @@ with pkgs;
>  
>    systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
>  
> -  tailscale = callPackage ../servers/tailscale { };
> +  tailscale = callPackage ../servers/tailscale {

`buildGoModule` already points to `1.20` for `release-23.05`
