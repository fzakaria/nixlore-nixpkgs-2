From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 03 Oct 2023 00:47:39 +0000
Message-ID: <254405.rc1343293378@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1343223953@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1343223953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343293378
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -332,6 +332,16 @@ in
>                  always allowed to connect.
>                '';
>              };
> +
> +            flake-registry = mkOption {
> +              type = types.str;

Yes, I didn't realize null was coerced to empty string.
