From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayws: init at unstable-2022-03-10
Date: Tue, 23 Aug 2022 21:19:19 +0000
Message-ID: <188078.rc953118537@nixpkgs.nixlore.dev>
In-Reply-To: <188078.patch.caf4a8ba2281@nixpkgs.nixlore.dev>
References: <188078@nixpkgs.nixlore.dev> <188078.patch.caf4a8ba2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188078#discussion_r953118537
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/ws.nix b/pkgs/applications/window-managers/sway/ws.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "514f3c664439cf2c11bb9096c7e1d3b8c0b898a2";
> +    sha256 = "sha256-vUnbn79v08riYLMBI8BxeBPpe/pHOWlraG7QAaohw3s=";
> +  };
> +
> +  cargoSha256 = "sha256-PvKpcTewajvbzUHPssBahWVcAQB3V/aMmOJ/wA0Nrv4=";
> +
> +  nativeBuildInputs = [];
> +  buildInputs = [ ];

You can remove these empty arrays, they're the default.
