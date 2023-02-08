From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 04:22:40 +0000
Message-ID: <215222.rc1099636040@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1099611614@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1099611614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099636040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,100 @@
> [...]
> +          bool
> +          int
> +          (nonEmptyListOf str)
> +          str
> +        ]);
> +
> +        options = {
> +          a = mkOption {

I guess we could just add these options outside of `settings`.
