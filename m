From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 27 Jul 2020 00:23:13 +0000
Message-ID: <93777.rc460593052@nixpkgs.nixlore.dev>
In-Reply-To: <93777.rc460572234@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.rc460572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460593052
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> [...]
> +    enable = lib.mkEnableOption "Enable matrix-corporal";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.matrix-corporal;
> +    };
> +
> +    settings = lib.mkOption {

I guess that would be `lib.types.attrs` ?
