From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 14 Oct 2023 22:37:44 +0000
Message-ID: <260962.rc1359666600@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359666600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,195 @@
> [...]
> +          description = mdDoc "Hostname alias(es).";
> +          type = either str (listOf str);
> +        };
> +      };
> +    in
> +    {
> +      enable = mkEnableOption (mdDoc ''
> +        Whether to synchronise your machine's IP address with a dynamic DNS provider using inadyn.

I think this has now double ``Wether to``
