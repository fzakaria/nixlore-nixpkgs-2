From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Wed, 08 Sep 2021 00:15:49 +0000
Message-ID: <133901.rc703933568@nixpkgs.nixlore.dev>
In-Reply-To: <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r703933568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
> @@ -67,9 +67,18 @@ in {
> [...]
> +        '';
> +      };
> +
>        packages = mkOption {
> -        default = [ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ];
> -        defaultText = "[ pkgs.stdenv pkgs.jre pkgs.git config.programs.ssh.package pkgs.nix ]";
> +        default = [ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ];
> +        defaultText = literalExample "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";

Isn't stdenv and nix available everywhere by default?
