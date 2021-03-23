From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Tue, 23 Mar 2021 13:46:59 +0000
Message-ID: <108745.rc599582383@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.d4eb53399377@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.d4eb53399377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r599582383
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +let
> +  inherit (lib) concatStringsSep mapAttrsToList;
> +in
> +buildGoModule rec {
> +  pname = "pomerium";
> +  version = "0.11.1";

```suggestion
  version = "0.13.3";
```
