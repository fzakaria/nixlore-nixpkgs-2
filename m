From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 10:59:09 +0000
Message-ID: <194207.rc991160626@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc991137878@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc991137878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991160626
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -131,10 +143,26 @@ let
> [...]
>        '';
>      };
> +
> +    packageOverrides = mkOption {
> +      default = const {};
> +      type = overrideFnType;
> +      description = lib.mdDoc ''
> +        **Deprecated.** Use `overlays` instead!

It was worth a try ;-)
