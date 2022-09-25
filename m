From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 18:05:38 +0000
Message-ID: <190496.rc979439049@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc979405872@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc979405872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979439049
X-GitHub-Login: NukaDuka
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

Since the author didn't document many of the available options, I had to find them by running `kthxbye --help`. Some of the options can be found in the upstream repo's README, but [the main go module](https://github.com/prymitive/kthxbye/blob/fd7f90469088b50f890e7692537d3ae6fa7973c0/cmd/kthxbye/main.go#L53) contains all of the available options, with a short description.
