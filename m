From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 21:09:34 +0000
Message-ID: <155252.rc785494859@nixpkgs.nixlore.dev>
In-Reply-To: <155252.patch.92eb5bc48e8c@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.patch.92eb5bc48e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785494859
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cfg = config.services.ethercalc;
> +in {
> +  options = {
> +    services.ethercalc = {
> +      enable = mkEnableOption "ethercalc, an online collaborative spreadsheet server (persistent state will be maintained under <filename>/var/lib/ethercalc</filename>)";
> +
> +      package = mkOption {
> +        default = pkgs.ethercalc;

This software is still being maintained right? I noticed there hasn't been a commit in over a year.
