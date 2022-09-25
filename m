From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 18:28:43 +0000
Message-ID: <190496.rc979441339@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc979405872@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc979405872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979441339
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,159 @@
> [...]
> +      example = true;
> +    };
> +
> +    extraOptions = mkOption {
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc ''
> +        Extra command line options.

Might be worth just linking to the README then... Unfortunate that they weren't better documented.
