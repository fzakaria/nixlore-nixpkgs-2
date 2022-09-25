From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 18:17:09 +0000
Message-ID: <190496.rc979440191@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc979406098@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc979406098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979440191
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,159 @@
> [...]
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc ''
> +        Extra command line options.
> +      '';
> +      example = literalExpression ''
> +        [
> +          "-extend-with-prefix 'ACK!'"

I've implemented all available command line options in the nix module, so there's no unique example left. I left this option in so that if anyone decides to override the package with a newer version, they'll be able to use the options which aren't available in the module.
