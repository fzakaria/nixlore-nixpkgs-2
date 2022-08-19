From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 Aug 2022 11:58:35 +0000
Message-ID: <176557.rc950115874@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc950056074@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc950056074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r950115874
X-GitHub-Login: roberth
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

`.driverInteractive` is crucial for using the `interactive` submodule, so it is worth repeating here.

`sec-running-nixos-tests-interactively` documents the user interface. `.driverInteractive` isn't just part of the UI but part of `interactive`'s _relation to_ the UI, so it should be mentioned here alongside the link.
