From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Sun, 26 Jul 2020 22:19:40 +0000
Message-ID: <93777.rc460580358@nixpkgs.nixlore.dev>
In-Reply-To: <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.patch.e1973fff10e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460580358
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.matrix-corporal;
> +    };
> +
> +    settings = lib.mkOption {
> +      default = {};

What about some sensitive defaults?
