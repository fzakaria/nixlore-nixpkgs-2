From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Tue, 17 May 2022 22:23:49 +0000
Message-ID: <167060.rc875306378@nixpkgs.nixlore.dev>
In-Reply-To: <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev> <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#discussion_r875306378
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/godns.nix b/nixos/modules/services/misc/godns.nix
> @@ -0,0 +1,97 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.godns;
> +        defaultText = literalExpression "pkgs.godns";
> +        description = "GoDNS package to use";
> +      };
> +
> +      settings = mkOption {

Please do what is done in https://github.com/NixOS/nixpkgs/blob/39369610f81a6d6043612fd7bc409bbef623081c/nixos/modules/services/audio/navidrome.nix#L16

Then the default settings will show in the option search
