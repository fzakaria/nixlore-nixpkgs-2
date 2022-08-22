From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 22 Aug 2022 06:33:46 +0000
Message-ID: <176557.rc951059256@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc950056074@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc950056074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r951059256
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
> @@ -6,11 +6,31 @@ in
>    options = {
>      interactive = mkOption {
>        description = mdDoc ''
> -        Tests [can be run interactively](#sec-running-nixos-tests-interactively).
> +        Tests [can be run interactively](#sec-running-nixos-tests-interactively)
> +        using the program in the test derivation's `.driverInteractive` attribute.

Ah now I found it in the manual section that was not part of the diff. Sorry for the noise.
