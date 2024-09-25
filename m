From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Wed, 25 Sep 2024 14:58:57 +0000
Message-ID: <154610.rc1775407614@nixpkgs.nixlore.dev>
In-Reply-To: <154610.rc1775405959@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.rc1775405959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1775407614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -17,36 +17,32 @@ inherit (lib) optional optionals optionalString;
> [...]
> +
> +  outputs = [ "out" "dev" "config_py" ];
> 
>    # Path fixups for the NixOS service.
>    postPatch = ''
>      patch meson.build <<EOF
> -    @@ -50,2 +50,2 @@
> +    @@ -50,2 +50,3 @@

It might be temporary.  We're now discussing upstream if we can have a more clever default, covering more systems on its own.
