From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/py-air-control: init
Date: Thu, 10 Dec 2020 19:03:00 +0000
Message-ID: <106067.rc540422332@nixpkgs.nixlore.dev>
In-Reply-To: <106067.rc540172410@nixpkgs.nixlore.dev>
References: <106067@nixpkgs.nixlore.dev> <106067.rc540172410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106067#discussion_r540422332
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/py-air-control.nix b/nixos/modules/services/monitoring/prometheus/exporters/py-air-control.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +in
> +{
> +  port = 9896;
> +  extraOpts = {
> +    deviceHostname = mkOption {
> +      type = types.str;
> +      example = ''"192.168.1.123"'';

Oh, that's an accident. Converted to `example = "192.168.1.123";`.
