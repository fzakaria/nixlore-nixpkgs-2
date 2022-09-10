From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sat, 10 Sep 2022 06:58:20 +0000
Message-ID: <190496.rc967608796@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc967527249@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc967527249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967608796
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,162 @@
> [...]
> +      example = "30s";
> +    };
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        The address to listen on for HTTP requests. (default "")

The package author made it so that ":8000" is equivalent to "0.0.0.0:8000". I'll change the default to "0.0.0.0" to make it more clear.
