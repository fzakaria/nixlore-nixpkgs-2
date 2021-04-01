From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 01 Apr 2021 11:37:35 +0000
Message-ID: <113244.rc605585576@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc604275029@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc604275029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r605585576
X-GitHub-Login: aanderse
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

Oh I see... some of these logs are intended to be user facing... build logs. Sorry. In that case definitely want to keep them :smile: and preferably do what @dotlambda said, logging to `/var/log`.

@tomberek do you need a hand with any of this?
