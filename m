From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 13:36:01 +0000
Message-ID: <192285.rc983553144@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982806919@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982806919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983553144
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          rev = "08971a81e68686f9ac465cfb6661d51c5e4e1e7f";
> +          hash = "sha256-sbo9Kcp2oT05o2GAF+IgziLPYmCkWgBfFMBCytmqg3Y=";
> +        };
> +
> +        beamDeps = with final; [ nimble_parsec ];
> +      };
> +      temple = beamPackages.buildMix rec {
> +        name = "temple";

I think the attribute required by `buildMix` is actually called `name`: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/beam-modules/build-mix.nix#L3>

Is that a misunderstanding on my part?
