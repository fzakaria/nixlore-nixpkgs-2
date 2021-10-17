From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Sun, 17 Oct 2021 02:24:36 +0000
Message-ID: <130151.rc730341149@nixpkgs.nixlore.dev>
In-Reply-To: <130151.patch.a24b5e511cf2@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.patch.a24b5e511cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r730341149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kweathercore/default.nix b/pkgs/development/libraries/kweathercore/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    qtlocation
> +  ];
> +
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +
> +  meta = with lib; {
> +    license = [ licenses.cc0 ];
> +    maintainers = [ maintainers.samueldr ];

`description`?
