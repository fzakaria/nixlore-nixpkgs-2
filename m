From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.napalm: 3.3.1 -> 3.4.1
Date: Thu, 12 May 2022 13:38:54 +0000
Message-ID: <172621.rc871393985@nixpkgs.nixlore.dev>
In-Reply-To: <172621.rc871380157@nixpkgs.nixlore.dev>
References: <172621@nixpkgs.nixlore.dev> <172621.rc871380157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172621#discussion_r871393985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
> @@ -1,23 +1,38 @@
> [...]
> +      sha256 = "sha256-uiou/rzmnFf4wAvXwmUsGJx99GeHWKJB2JrMM1kLakM=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "netmiko>=3.3.0,<4.0.0" "netmiko"
> +  '';

Yeah, probably but I am not going to experiment with that right now and have the chance to find first adopters bugs.
