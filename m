From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 18:19:35 +0000
Message-ID: <190496.rc979440453@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc979406707@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc979406707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979440453
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,159 @@
> [...]
> +        ];
> +      '';
> +    };
> +
> +    alertmanager = {
> +      timeout = mkOption {
> +        type = types.str;
> +        default = "1m0s";

These are golang durations (https://pkg.go.dev/time#ParseDuration), I'll add a link to the documentation for this.
