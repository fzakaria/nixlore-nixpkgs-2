From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Wed, 05 Jan 2022 07:28:27 +0000
Message-ID: <153388.rc778596821@nixpkgs.nixlore.dev>
In-Reply-To: <153388.rc777766741@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev> <153388.rc777766741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#discussion_r778596821
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -151,141 +151,140 @@ in {
> [...]
> -            -F /etc/seafile \
> -            -c ${ccnetDir} \
> -            -d ${dataDir} \
> -            -l /var/log/seafile/server.log \
> -            -P /run/seafile/server.pid \
> -            -p /run/seafile
> +    systemd.services =
> +      let

They were automatically formatted with `nixpkgs-fmt`, I changed them back for now to make the diff easier to read.
