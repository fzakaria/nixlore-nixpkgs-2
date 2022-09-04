From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: expands the module
Date: Sun, 04 Sep 2022 16:52:50 +0000
Message-ID: <189396.rc962342218@nixpkgs.nixlore.dev>
In-Reply-To: <189396.rc962333187@nixpkgs.nixlore.dev>
References: <189396@nixpkgs.nixlore.dev> <189396.rc962333187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189396#discussion_r962342218
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -1,60 +1,546 @@
> [...]
> +
> +    extraConfig = mkOption {
> +      type = attrs;
> +      default = {};
> +      description = mdDoc ''
> +        Extra configuration to pass to Tempo service.
>          See https://grafana.com/docs/tempo/latest/configuration/ for available options.
>        '';

Thanks for the feedback @K900 and @SuperSandro2000.  Will review RFC42 in detail over the next few days and comment further after that.
