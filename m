From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Wed, 10 Feb 2021 22:34:49 +0000
Message-ID: <112682.rc574126627@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r574126627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,81 @@
> [...]
> +          Port the server will listen on.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        example = "[::]";

Can't we listen on ipv4 and ipv6?
