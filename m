From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add option to support 'alert_relabel_configs'
Date: Mon, 08 Nov 2021 21:27:50 +0000
Message-ID: <136672.rc745105701@nixpkgs.nixlore.dev>
In-Reply-To: <136672.rc745076031@nixpkgs.nixlore.dev>
References: <136672@nixpkgs.nixlore.dev> <136672.rc745076031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136672#discussion_r745105701
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -851,6 +852,22 @@ in {
>        '';
>      };
>  
> +    alertRelabelConfigs = mkOption {
> +      type = types.listOf types.attrs;

Good point. Thanks. :-) I changed it.
