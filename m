From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:40:00 +0000
Message-ID: <209325.rc1069388144@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069388144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/service-runner.nix b/nixos/modules/testing/service-runner.nix
> @@ -107,10 +109,9 @@ let
> [...]
> -    description = lib.mdDoc ''
> -        A script that runs the service outside of systemd,
> -        useful for testing or for using NixOS services outside
> -        of NixOS.
> +    description = mdDoc ''
> +      A script that runs the service outside of systemd, useful for testing or
> +      for using NixOS services outside of NixOS.
>      '';

We should not change formatting that changes the code to avoid unnecessary possibilities  regressions.
