From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sun, 15 Jan 2023 16:37:08 +0000
Message-ID: <207567.rc1070636687@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1070636687
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +    package = lib.mkPackageOptionMD pkgs "photoprism" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      description = lib.mdDoc ''
> +        See [the getting-stated guide](https://docs.photoprism.app/getting-started/config-options/) for available options.

getting-started
