From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:31:54 +0000
Message-ID: <246253.rc1279388043@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279388043
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
> @@ -35,13 +35,25 @@ buildGoModule rec {
>  
>    # gonvml and go-dcgm do not work with ELF BIND_NOW hardening because not all
>    # symbols are available on startup.
> -  hardeningDisable = [ "bindnow" ];
> +  hardeningDisable = ["bindnow"];

Are these style changes necessary?
