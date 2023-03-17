From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: add NixOS module
Date: Fri, 17 Mar 2023 10:40:46 +0000
Message-ID: <221169.rc1140067728@nixpkgs.nixlore.dev>
In-Reply-To: <221169.r1345691646@nixpkgs.nixlore.dev>
References: <221169@nixpkgs.nixlore.dev> <221169.r1345691646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221169#discussion_r1140067728
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/opentelemetry-collector.nix b/nixos/modules/services/opentelemetry-collector.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  cfg = config.services.opentelemetry-collector;
> +  opentelemetry-collector = cfg.package;
> +
> +  settingsFormat = pkgs.formats.yaml {};
> +in {
> +  options.services.opentelemetry-collector = {
> +    enable = mkEnableOption (lib.mdDoc "Opentelemetry Collector");

nit:
```suggestion
    enable = mkEnableOption (lib.mdDoc "OpenTelemetry Collector");
```
