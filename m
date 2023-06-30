From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 11:42:55 +0000
Message-ID: <228288.rc1247771240@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205918452@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205918452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247771240
X-GitHub-Login: Cynerd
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

I do not understand. It is after `version` field. Possiby that src should be before inputs?
