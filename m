From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dprint: init at 0.15.0
Date: Wed, 30 Jun 2021 23:49:24 +0000
Message-ID: <128784.rc661880486@nixpkgs.nixlore.dev>
In-Reply-To: <128784.patch.b5b2f19c222f@nixpkgs.nixlore.dev>
References: <128784@nixpkgs.nixlore.dev> <128784.patch.b5b2f19c222f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128784#discussion_r661880486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-1DUGp+HiiY03fyZ+b8hNUBIfuQV5Z/gEcOxc/vG3YiA=";
> +  };
> +
> +  cargoSha256 = "sha256-twFXA8A+vP1n6IFJO78fKNs+FC2ui46rj1JmJ/eq3wc=";
> +
> +  # Tests fail because they expect a test WASM plugin. Tests already run for
> +  # every commit upstream on GitHub Actions

It is still nice to know if the program works in the nix environment, too.
