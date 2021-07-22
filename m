From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Thu, 22 Jul 2021 01:03:06 +0000
Message-ID: <130617.rc674438206@nixpkgs.nixlore.dev>
In-Reply-To: <130617.patch.ae863924e2ce@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.patch.ae863924e2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r674438206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fluidd/default.nix b/pkgs/applications/misc/fluidd/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    name = "fluidd-v${version}.zip";
> +    url = "https://github.com/cadriel/fluidd/releases/download/v${version}/fluidd.zip";
> +    sha256 = "1qwj25xvvxvm1fxx216nn2gp7js4d682mm3l4s7ns90fc5ygvc8i";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];

Overwriting phases is not allowed.
