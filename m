From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Mon, 07 Nov 2022 12:16:35 +0000
Message-ID: <189119.rc1015352300@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc1009661835@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc1009661835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r1015352300
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/alertmanager-executor.nix b/nixos/modules/services/monitoring/alertmanager-executor.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +let
> +  cfg = config.services.alertmanager-executor;
> +  settingsFormat = pkgs.formats.yaml {};
> +in {
> +  options = {
> +    services.alertmanager-executor = {
> +      enable = mkEnableOption "alertmanager-executor (aka prometheus-am-executor)";

Thanks, applied in [557f5df](https://github.com/NixOS/nixpkgs/pull/189119/commits/557f5df95c1c29ba3a7abb3372242b89ad1d960a).
