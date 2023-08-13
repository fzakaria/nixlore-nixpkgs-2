From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sun, 13 Aug 2023 22:07:12 +0000
Message-ID: <247118.rc1292862785@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1284676063@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1284676063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1292862785
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +        cp ${managementFile} ${stateDir}/config.json
> +        cat ${stateDir}/config.json
> +
> +        mkdir -p ${stateDir}/data
> +
> +        rm -rf ${stateDir}/web-ui
> +        mkdir -p ${stateDir}/web-ui
> +        cp -R ${pkgs.netbird-dashboard}/* ${stateDir}/web-ui

IMO an upstream solution seems to be aligned with their goals anyway, so only if they refuse I would start resorting to alternatives.
