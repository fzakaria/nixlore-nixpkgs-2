From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: expands the module
Date: Sun, 04 Sep 2022 15:36:10 +0000
Message-ID: <189396.rc962333187@nixpkgs.nixlore.dev>
In-Reply-To: <189396.patch.a54462315579@nixpkgs.nixlore.dev>
References: <189396@nixpkgs.nixlore.dev> <189396.patch.a54462315579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189396#discussion_r962333187
X-GitHub-Login: SuperSandro2000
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

Like already said before me: This is a big step backwards compared to freeform settings.
