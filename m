From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 20:10:46 +0000
Message-ID: <192671.rc990833787@nixpkgs.nixlore.dev>
In-Reply-To: <192671.rc990817769@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.rc990817769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990833787
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,106 @@
> [...]
> +      };
> +
> +    security.please.settings = rec {
> +      wheel_run_as_root = {
> +        type = "run";
> +        name = "wheel";
> +        group = true;
> +        target = "root";

Makes sense. Changed.
