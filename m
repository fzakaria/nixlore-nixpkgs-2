From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 13:57:00 +0000
Message-ID: <108745.rc553957290@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553930151@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553930151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r553957290
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +    inherit (types.str) merge;
> +  };
> +in
> +{
> +  options.services.pomerium = {
> +    enable = mkEnableOption "the Pomerium authenticating reverse proxy";
> +
> +    bindLowPort = mkOption {

There is, but I couldn't be bothered to parse it out of the Go-style bind address.
