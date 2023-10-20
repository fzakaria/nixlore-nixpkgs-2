From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Fri, 20 Oct 2023 10:13:28 +0000
Message-ID: <243476.rc1366771049@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359754131@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359754131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1366771049
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/ayatana-indicators.nix b/nixos/modules/services/desktops/ayatana-indicators.nix
> @@ -0,0 +1,54 @@
> [...]
> +  options.services.ayatana-indicators = {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      Ayatana Indicators, a continuation of Canonical's Application Indicators
> +    '');
> +
> +    packages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];

`example` added, `description` expanded.
