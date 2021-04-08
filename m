From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Thu, 08 Apr 2021 02:09:14 +0000
Message-ID: <91318.rc609209413@nixpkgs.nixlore.dev>
In-Reply-To: <91318.rc606390882@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.rc606390882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r609209413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-proxy-rust.nix b/nixos/modules/services/networking/doh-proxy-rust.nix
> @@ -0,0 +1,69 @@
> [...]
> +    enable = mkEnableOption "doh-proxy-rust";
> +
> +    flags = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      example = literalExample [ "--server-address=9.9.9.9:53" ];
> +      description = ''
> +        A list of command-line flags to pass to doh-proxy.

Yes that is correct. You can render the manual and take a look with this: `~/nixpkgs (master)> nix-build nixos/release.nix -A manual.x86_64-linux`.
