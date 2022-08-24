From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayws: init at unstable-2022-03-10
Date: Wed, 24 Aug 2022 14:10:31 +0000
Message-ID: <188078.rc953854625@nixpkgs.nixlore.dev>
In-Reply-To: <188078.rc953118537@nixpkgs.nixlore.dev>
References: <188078@nixpkgs.nixlore.dev> <188078.rc953118537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188078#discussion_r953854625
X-GitHub-Login: AtilaSaraiva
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

Thanks for the review! I removed them now.
