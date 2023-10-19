From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 07:16:20 +0000
Message-ID: <258558.rc1365025130@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1364122246@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1364122246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365025130
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,158 @@
> [...]
> +    package = mkOption {
> +      internal = true;
> +      type = types.package;
> +      default = pkgs.c2FmZQ;
> +    };
> +
> +    args = mkOption {
> +      internal = true;

https://nixos.org/manual/nixpkgs/stable/#function-library-lib.options.mkOption
