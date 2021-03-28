From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/github-runner: init at v2.277.1
Date: Sun, 28 Mar 2021 22:21:22 +0000
Message-ID: <116775.rc602941380@nixpkgs.nixlore.dev>
In-Reply-To: <116775.rc602938989@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev> <116775.rc602938989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775#discussion_r602941380
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -0,0 +1,289 @@
> [...]
> +      type = types.nullOr types.str;
> +      description = ''
> +        Name of the runner to configure. Defaults to the hostname.
> +
> +        Changing this option triggers a new runner registration.
> +      '';
> +      example = "nixos";
> +      default = null;

Good catch, thanks! Hopefully this is fixed in 9dcd2ec516fcf30f1c34afe4122a82306da5ef62.
