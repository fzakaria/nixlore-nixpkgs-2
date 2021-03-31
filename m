From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Wed, 31 Mar 2021 02:33:15 +0000
Message-ID: <117946.rc604552785@nixpkgs.nixlore.dev>
In-Reply-To: <117946.patch.a364121ef903@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.patch.a364121ef903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r604552785
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -0,0 +1,79 @@
> [...]
> +let cfg = config.services.ombi;
> +
> +in {
> +  options = {
> +    services.ombi = {
> +      enable = mkEnableOption ''
> +        Ombi.
> +        Optionally see https://docs.ombi.app/info/reverse-proxy/ on how to set up a reverse proxy.

You don't need the final `.` with `mkEnableOption`.

Might also be nice to use `<xlink` around the link so it is easily clickable from docs.
