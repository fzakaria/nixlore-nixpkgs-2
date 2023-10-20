From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Fri, 20 Oct 2023 17:24:52 +0000
Message-ID: <260962.rc1367304747@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1367304747
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,199 @@
> [...]
> +          description = mdDoc "Hostname alias(es).";
> +          type = either str (listOf str);
> +        };
> +      };
> +    in
> +    {
> +      enable = mkEnableOption (mdDoc ''
> +        synchronise your machine's IP address with a dynamic DNS provider using inadyn.

mkEnableOption adds a dot at the end, so please remove the extra dot at the end here (above).
