From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 25 May 2023 19:18:07 +0000
Message-ID: <228288.rc1205918452@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.61a503c2fa94@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.61a503c2fa94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1205918452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mqtt2influxdb/default.nix b/pkgs/development/python-modules/mqtt2influxdb/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    paho-mqtt
> +    py-expression-eval
> +    pyaml
> +    pycron
> +    schema
> +  ];
> +
> +  src = fetchFromGitHub {

src should be put after version
