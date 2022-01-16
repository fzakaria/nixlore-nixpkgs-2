From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 20:14:07 +0000
Message-ID: <155252.rc785489183@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487397@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785489183
X-GitHub-Login: pennae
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
> +        default = pkgs.whitebophir;

might be nice to also add a test that ethercalc comes up properly when configured through the module, if you're up for that :)
