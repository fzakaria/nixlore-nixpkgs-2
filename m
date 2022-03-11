From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguard-exporter: add service
Date: Fri, 11 Mar 2022 17:19:19 +0000
Message-ID: <163676.rc824919070@nixpkgs.nixlore.dev>
In-Reply-To: <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
References: <163676@nixpkgs.nixlore.dev> <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163676#discussion_r824919070
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
> @@ -0,0 +1,118 @@
> [...]
> +  options.services.adguard-exporter = {
> +    enable = mkEnableOption "adguard-exporter";
> +
> +    interval = mkOption {
> +      type = types.str;
> +      default = "10s";
> +      description = ''
> +        Interval of time the exporter will fetch data from Adguard

option descriptions (excluding the text of `mkEnableOption`) should end in a `.`, otherwise the generated manual looks weird.
