From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 22 Jul 2022 20:05:24 +0000
Message-ID: <180598.rc927956093@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916746091@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916746091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r927956093
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +let
> +  cfg = config.services.alps;
> +in {
> +  options.services.alps = {
> +    enable = mkEnableOption "alps";
> +
> +    port = mkOption {

I also prefer to split it into options so its easier to use from the user site. Less opportunity to miss configure.
