From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sat, 05 Mar 2022 18:16:36 +0000
Message-ID: <156096.rc820133563@nixpkgs.nixlore.dev>
In-Reply-To: <156096.rc820119051@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.rc820119051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r820133563
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -435,7 +460,12 @@ stdenv.mkDerivation {
>      "-Dsmack=true"
>      "-Db_pie=true"
>      "-Dinstall-sysconfdir=false"
> -    "-Defi-ld=${stdenv.cc.bintools.targetPrefix}ld"
> +    "-Defi-ld=gold"

https://github.com/NixOS/nixpkgs/pull/150491#discussion_r767351535
