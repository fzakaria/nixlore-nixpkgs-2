From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 11:43:28 +0000
Message-ID: <228288.rc1247771692@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205918517@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205918517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247771692
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mqtt2influxdb/default.nix b/pkgs/development/python-modules/mqtt2influxdb/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hardwario/bch-mqtt2influxdb";
> +    description = "Flexible MQTT to InfluxDB Bridge";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [cynerd];

Ok. Changed in all new packages.
