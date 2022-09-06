From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Tue, 06 Sep 2022 20:57:27 +0000
Message-ID: <189807.rc964160098@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc962899635@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc962899635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r964160098
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -r . $out/
> +    mkdir -p $out/node_modules
> +    cp -r ${deps.package}/lib/node_modules/uptime-kuma/node_modules/ $out
> +    cp -r ${dist} $out/dist/

Yes we can
