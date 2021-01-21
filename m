From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 22:34:14 +0000
Message-ID: <109561.rc562241707@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562215602@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562215602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562241707
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +  options.services.matrix-dendrite = {
> +    enable = lib.mkEnableOption "matrix.org dendrite";
> +    stateDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "matrix-dendrite";
> +      description = ''
> +        The directory where matrix-dendrite stores its stateful data such as
> +        certificates, media and uploads.

Went with the former option, unless you think the other way is better!
