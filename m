From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npiet: init at 1.3f
Date: Wed, 22 Sep 2021 20:38:06 +0000
Message-ID: <139000.rc714292588@nixpkgs.nixlore.dev>
In-Reply-To: <139000.patch.b23cf25c51f0@nixpkgs.nixlore.dev>
References: <139000@nixpkgs.nixlore.dev> <139000.patch.b23cf25c51f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139000#discussion_r714292588
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/npiet/default.nix b/pkgs/development/interpreters/npiet/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-Le2FYGKr1zWZ6F4edozmvGC6LbItx9aptidj3KBLhVo=";
> +  };
> +
> +  buildInputs = [ gd giflib libpng ];
> +
> +  nativeBuildInputs = [ groff ];
> +
> +  prePatch = ''

We usually do manual hackery as a `postPatch` (because any `patches` anyone adds are presumably patches _against_ the distributed source.
