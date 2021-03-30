From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 21:28:02 +0000
Message-ID: <113244.rc604443714@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc604275029@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc604275029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604443714
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        The python package to use. It should contain references to the *srht modules and also
> +        gunicorn.
> +      '';
> +    };
> +
> +    statePath = mkOption {
> +      type = types.path;
> +      default = "/var/sourcehut";

I'm not familiar with `StateDirectory`, not opposed to it in theory.
