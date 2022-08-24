From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayws: init at unstable-2022-03-10
Date: Wed, 24 Aug 2022 14:10:48 +0000
Message-ID: <188078.rc953854991@nixpkgs.nixlore.dev>
In-Reply-To: <188078.rc953104272@nixpkgs.nixlore.dev>
References: <188078@nixpkgs.nixlore.dev> <188078.rc953104272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188078#discussion_r953854991
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/ws.nix b/pkgs/applications/window-managers/sway/ws.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-PvKpcTewajvbzUHPssBahWVcAQB3V/aMmOJ/wA0Nrv4=";
> +
> +  nativeBuildInputs = [];
> +  buildInputs = [ ];
> +
> +  # has not tests

Thanks for the review! Indeed seems better that way, done!
